From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Fri, 25 Feb 2022 04:12:20 +0000
Message-ID: <158613.rc814461653@nixpkgs.nixlore.dev>
In-Reply-To: <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev> <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#discussion_r814461653
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -51,46 +69,54 @@ let
> [...]
>      # can be manually overriden
> -    openssl = null;
>    };
>    hadoop2 = common rec {
>      pname = "hadoop";
>      version = "2.10.1";
> -    sha256 = "1w31x4bk9f2swnx8qxx0cgwfg8vbpm6cy5lvfnbbpl3rsjhmyg97";
> +    sha256 = {

```suggestion
    sha256.x86_64-linux = "1w31x4bk9f2swnx8qxx0cgwfg8vbpm6cy5lvfnbbpl3rsjhmyg97";
```
