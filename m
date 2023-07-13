From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.371 -> 0.372
Date: Thu, 13 Jul 2023 01:46:07 +0000
Message-ID: <242963.rc1261884227@nixpkgs.nixlore.dev>
In-Reply-To: <242963.patch.68b134cdfc35@nixpkgs.nixlore.dev>
References: <242963@nixpkgs.nixlore.dev> <242963.patch.68b134cdfc35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242963#discussion_r1261884227
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hwdata/default.nix b/pkgs/os-specific/linux/hwdata/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.372";
>  
>    src = fetchFromGitHub {
>      owner = "vcrhonek";
>      repo = "hwdata";
>      rev = "v${version}";
> -    sha256 = "sha256-bK61nvuzm8LTotVSBtGyBMELZPqoENkPM4NKtgEx9qw=";
> +    sha256 = "sha256-XC0U5UsOjTveRj1b0e1TBlYv/tKebSOu/YEGt/rmAHw=";

```suggestion
    hash = "sha256-XC0U5UsOjTveRj1b0e1TBlYv/tKebSOu/YEGt/rmAHw=";
```
