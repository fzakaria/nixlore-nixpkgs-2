From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g4music: init at 2.4
Date: Tue, 15 Aug 2023 18:06:52 +0000
Message-ID: <242943.rc1294943469@nixpkgs.nixlore.dev>
In-Reply-To: <242943.rc1294895085@nixpkgs.nixlore.dev>
References: <242943@nixpkgs.nixlore.dev> <242943.rc1294895085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242943#discussion_r1294943469
X-GitHub-Login: drupol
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

I'm glad to spread the good practices :)
