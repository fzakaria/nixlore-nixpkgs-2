From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g4music: init at 2.4
Date: Tue, 15 Aug 2023 18:05:58 +0000
Message-ID: <242943.rc1294942741@nixpkgs.nixlore.dev>
In-Reply-To: <242943.rc1294895085@nixpkgs.nixlore.dev>
References: <242943@nixpkgs.nixlore.dev> <242943.rc1294895085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242943#discussion_r1294942741
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/g4music/default.nix b/pkgs/applications/audio/g4music/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, libadwaita
> +, meson
> +, ninja
> +, pkg-config
> +, vala
> +, wrapGAppsHook4
> +}:
> +stdenv.mkDerivation rec {

I see, wasn't aware of that, but will be with future recipes :). I've now pushed an update to include this pattern instead of rec.
