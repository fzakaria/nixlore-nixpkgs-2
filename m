From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.aioambient: clean up build dependency constraints
Date: Tue, 22 Aug 2023 16:02:26 +0000
Message-ID: <250687.rc1301868970@nixpkgs.nixlore.dev>
In-Reply-To: <250687.patch.4871dd06865c@nixpkgs.nixlore.dev>
References: <250687@nixpkgs.nixlore.dev> <250687.patch.4871dd06865c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250687#discussion_r1301868970
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioambient/default.nix b/pkgs/development/python-modules/aioambient/default.nix
> @@ -27,6 +28,15 @@ buildPythonPackage rec {
>      hash = "sha256-ar2UGSlVukMD5EZsEn7TFfIOovaI+B3Ym+UeGo95oks=";
>    };
>  
> +  patches = [
> +    # https://github.com/bachya/aioambient/pull/295

Can you please add a short comment on what this patch does
