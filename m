From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pelican: 4.5.4 -> 4.6.0
Date: Thu, 26 Aug 2021 11:44:12 +0000
Message-ID: <134787.rc696550055@nixpkgs.nixlore.dev>
In-Reply-To: <134787.patch.ef3a076c4e50@nixpkgs.nixlore.dev>
References: <134787@nixpkgs.nixlore.dev> <134787.patch.ef3a076c4e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134787#discussion_r696550055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
> @@ -1,39 +1,49 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "getpelican";
> -    repo = "pelican";
> +    repo = pname;
>      rev = version;
> -    sha256 = "08l8kk3c7ca1znxmgdmfgzn28dzjcziwflzq80fn9zigqj0y7fi8";
> +    sha256 = "10a0dl8aw1vhyz8nangcd3cqwpa2axmqrr04c1k390qlnd3lr8yc";

```suggestion
    sha256 = "0xrz0cmjyaylr81rmy5i3qbp4ms1iwh0gpb07q1dwljffb8xzbhr";
```
