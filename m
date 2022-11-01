From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Tue, 01 Nov 2022 12:21:08 +0000
Message-ID: <195473.rc1010365627@nixpkgs.nixlore.dev>
In-Reply-To: <195473.rc1010333307@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.rc1010333307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1010365627
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/darwin.nix b/pkgs/applications/audio/spotify/darwin.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit pname meta;
> +
> +  version = "1.1.97.962.g24733a46";
> +
> +  src = if stdenv.isAarch64 then (
> +    fetchurl {
> +      url = "https://download.scdn.co/SpotifyARM64.dmg";

Fixed :+1:
