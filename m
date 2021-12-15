From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.21.2 -> 1.0.1
Date: Wed, 15 Dec 2021 10:36:24 +0000
Message-ID: <150807.rc769499342@nixpkgs.nixlore.dev>
In-Reply-To: <150807.patch.00141904d5db@nixpkgs.nixlore.dev>
References: <150807@nixpkgs.nixlore.dev> <150807.patch.00141904d5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150807#discussion_r769499342
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
> @@ -8,13 +8,13 @@ let
> [...]
> +    version = "1.0.1";
>  
>      src = fetchFromGitHub {
>        owner = "hexpm";
>        repo = "hex";
>        rev = "v${version}";
> -      sha256 = "18vwrc5b7pyi3nifmx5hd5wbz8fy3h6sfvkmskjg5acmz66fys0g";
> +      sha256 = "sha256-qL7StN0YEngbkHhwM2tU+6klNC4ltzim0kNw/aLyagc=";

I get this build error:

```
specified: sha256-qL7StN0YEngbkHhwM2tU+6klNC4ltzim0kNw/aLyagc=
   got:    sha256-5g2MDbStlUrAPQCv1xWp+oPyRIOqARmlsKo/ONLTLnY=
```
