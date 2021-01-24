From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts: unstable-2020-06-17 -> 0.0.9
Date: Sun, 24 Jan 2021 13:20:24 +0000
Message-ID: <110690.rc563291793@nixpkgs.nixlore.dev>
In-Reply-To: <110690.patch.5fc4e480f2bf@nixpkgs.nixlore.dev>
References: <110690@nixpkgs.nixlore.dev> <110690.patch.5fc4e480f2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110690#discussion_r563291793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -47,35 +47,30 @@ python3Packages.buildPythonApplication rec {
> [...]
> -    rev = "72a6ac54c8cfaa407fc64b660248c6a788bdd381";
> -    sha256 = "1wvs264if9n5xzwi7ryxvwj1j513szp6sfj6n587xk1fphi0921f";
> +    rev = "d320ccf6c66671087ee69561b651f7f877a584af";
> +    sha256 = "sha256-11WajttY2Y0Ng4vOnFX11A3VnMbd3BIDSxt24ScdOaM=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Can fetchpatch be removed from inputs?
