From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.3.4 -> 1.4.231
Date: Mon, 28 Feb 2022 18:04:57 +0000
Message-ID: <161663.rc816129395@nixpkgs.nixlore.dev>
In-Reply-To: <161663.patch.c267e9ce37dd@nixpkgs.nixlore.dev>
References: <161663@nixpkgs.nixlore.dev> <161663.patch.c267e9ce37dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161663#discussion_r816129395
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -72,66 +49,63 @@ let
> [...]
>  
>      # Needs submodules
>      src = fetchFromGitHub {
>        owner = "mumble-voip";
>        repo = "mumble";
> -      rev = version;
> -      sha256 = "sha256-njovShQpW0JNeeE8VugdmGzDk3fKG8/fcJoBgdyTZug=";
> +      rev = "9e0e274d6a9d8a9919267e747d05d0500d150560";

This still needs a comment explaining how this revision came to be such that it can be updated properly in the future.
