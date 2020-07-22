From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.sponsorblock: init
Date: Wed, 22 Jul 2020 10:00:54 +0000
Message-ID: <92507.rc458679553@nixpkgs.nixlore.dev>
In-Reply-To: <92507.rc458596062@nixpkgs.nixlore.dev>
References: <92507@nixpkgs.nixlore.dev> <92507.rc458596062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92507#discussion_r458679553
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mpv_sponsorblock";
> +  version = "f71e49e"; # 2020-07-05
> +
> +  src = fetchFromGitHub {
> +    owner = "po5";
> +    repo = "mpv_sponsorblock";
> +    rev = version;

Amended.
