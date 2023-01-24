From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-livesplit-one: init at 0.2.0
Date: Tue, 24 Jan 2023 08:17:24 +0000
Message-ID: <212262.rc1084929559@nixpkgs.nixlore.dev>
In-Reply-To: <212262.r1266987541@nixpkgs.nixlore.dev>
References: <212262@nixpkgs.nixlore.dev> <212262.r1266987541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212262#discussion_r1084929559
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one.nix
> @@ -0,0 +1,37 @@
> [...]
> +, rustPlatform
> +, cmake
> +, fontconfig
> +, obs-studio
> +, pkg-config
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Move this file to `pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix` (create the `obs-livesplit-one` folder).

This makes it easier to add patches later.
