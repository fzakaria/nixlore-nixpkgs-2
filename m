From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Thu, 08 Jul 2021 10:15:51 +0000
Message-ID: <121373.rc666061558@nixpkgs.nixlore.dev>
In-Reply-To: <121373.patch.b1fdeba5408f@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev> <121373.patch.b1fdeba5408f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#discussion_r666061558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/golden-cheetah/default.nix b/pkgs/applications/misc/golden-cheetah/default.nix
> @@ -16,18 +16,18 @@ let
> [...]
> +  version = "unstable-2021-05-01";
>  
>    src = fetchFromGitHub {
>      owner = "GoldenCheetah";
>      repo = "GoldenCheetah";
> -    rev = "V${version}";
> -    sha256 = "1lyd0b2s3s9c2ppj7l4hf3s4gfzscaaam2pbiaby714bi9nr0ka7";
> +    rev = "v3.5-DEV1804-1240-gc9e01353a";

```suggestion
    rev = "v${version}";
```
