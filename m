From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adbfs-rootless: 2016-10-02 -> unstable-2023-03-21
Date: Wed, 10 May 2023 09:52:01 +0000
Message-ID: <231040.rc1189660776@nixpkgs.nixlore.dev>
In-Reply-To: <231040.patch.80a1a58c2e48@nixpkgs.nixlore.dev>
References: <231040@nixpkgs.nixlore.dev> <231040.patch.80a1a58c2e48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231040#discussion_r1189660776
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/adbfs-rootless/default.nix b/pkgs/development/mobile/adbfs-rootless/default.nix
> @@ -1,31 +1,30 @@
> [...]
> +, fuse
> +, android-tools
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "adbfs-rootless";
> -  version = "2016-10-02";
> +  version = "2023-03-21";

```suggestion
  version = "unstable-2023-03-21";
```
