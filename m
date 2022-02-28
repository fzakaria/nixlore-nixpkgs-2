From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.3.4 -> 1.4.231
Date: Mon, 28 Feb 2022 20:19:30 +0000
Message-ID: <161663.rc816221269@nixpkgs.nixlore.dev>
In-Reply-To: <161663.rc816129395@nixpkgs.nixlore.dev>
References: <161663@nixpkgs.nixlore.dev> <161663.rc816129395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161663#discussion_r816221269
X-GitHub-Login: felixsinger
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

To be honest, not sure what to comment there "that it can be updated properly in the future". I decided for that revision just because 1.4.230 is missing a lot of things, which are part of 1.4.231. In other words, for me the release of 1.4.230 is incomplete.

So as long as nothing critical appears and we have don't have to act, the next update will use an official stable release as usual.
