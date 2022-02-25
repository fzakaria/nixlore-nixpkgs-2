From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.3.4 -> 1.4.231
Date: Fri, 25 Feb 2022 18:22:05 +0000
Message-ID: <161663.rc814995030@nixpkgs.nixlore.dev>
In-Reply-To: <161663.rc814974299@nixpkgs.nixlore.dev>
References: <161663@nixpkgs.nixlore.dev> <161663.rc814974299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161663#discussion_r814995030
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -72,66 +49,63 @@ let
> [...]
>      # Needs submodules
>      src = fetchFromGitHub {
>        owner = "mumble-voip";
>        repo = "mumble";
> -      rev = version;
> -      sha256 = "sha256-njovShQpW0JNeeE8VugdmGzDk3fKG8/fcJoBgdyTZug=";
> +      rev = "9e0e274d6a9d8a9919267e747d05d0500d150560";
> +      sha256 = "0whvb4nlf7gjf2v7wsaq0ir18mshhw5wi8c9q9qz43wnh42nn2qi";

The build number (here 231) is just a number from their CI pointing to a specific commit, which is the commit from above. So it is a somewhat "official" version. See https://mumble.info/build-number.json.

The 1.4.x branch contains many improvements and fixes I would like to have. So I asked for a new build number instead of using patch files.
