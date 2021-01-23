From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.9.4 -> 0.10.0
Date: Sat, 23 Jan 2021 10:23:24 +0000
Message-ID: <109532.rc563070351@nixpkgs.nixlore.dev>
In-Reply-To: <109532.rc558981342@nixpkgs.nixlore.dev>
References: <109532@nixpkgs.nixlore.dev> <109532.rc558981342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109532#discussion_r563070351
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -105,6 +107,11 @@ in rustPlatform.buildRustPackage rec {
>      pipInstallPhase
>    '';
>  
> +  disabledTests = [

Thanks, and sorry for the delay (busy week). Should be fixed now.
