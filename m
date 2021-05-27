From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faust2: unstable-2020-08-27 -> 2.30.5, faustlive: unstable-dev-2020-08-03 -> 2.5.5
Date: Thu, 27 May 2021 00:58:00 +0000
Message-ID: <124063.rc640217330@nixpkgs.nixlore.dev>
In-Reply-To: <124063.patch.efe166726f62@nixpkgs.nixlore.dev>
References: <124063@nixpkgs.nixlore.dev> <124063.patch.efe166726f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124063#discussion_r640217330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
> @@ -20,13 +20,14 @@ with lib.strings;
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "grame-cncm";
>      repo = "faust";
> -    rev = "c10f316fa90f338e248787ebf55e3795c3a0d70e";
> -    sha256 = "068pm04ddafbsj2r8akdpqyzb0m8mp9ql0rgi83hcqs4ndr8v7sb";
> +    rev = version;
> +    # sha256 = "13j1vkz2sdzs9fmmr9jy5cm9ll00lzapvhkkjsym1s3g91wlryl5";

```suggestion
```
