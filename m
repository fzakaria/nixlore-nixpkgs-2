From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sun, 25 Jul 2021 16:14:18 +0000
Message-ID: <130380.rc676168444@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.243f51d34a08@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.243f51d34a08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r676168444
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/power/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/power/default.nix
> @@ -51,6 +53,13 @@ stdenv.mkDerivation rec {
>      wingpanel
>    ];
>  
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      gnome-power-manager = gnome.gnome-power-manager;

~~My fault... Will fix this 9 hours later when I wake up...~~ Fixed
