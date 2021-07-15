From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayr: init at 0.6.1
Date: Thu, 15 Jul 2021 15:36:50 +0000
Message-ID: <129902.rc670577625@nixpkgs.nixlore.dev>
In-Reply-To: <129902.rc669992328@nixpkgs.nixlore.dev>
References: <129902@nixpkgs.nixlore.dev> <129902.rc669992328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129902#discussion_r670577625
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swayr/icon-paths.patch b/pkgs/tools/wayland/swayr/icon-paths.patch
> @@ -0,0 +1,17 @@
> [...]
> +@@ -197,6 +197,12 @@ impl Default for Format {
> +             ),
> +             urgency_end: Some("".to_string()),
> +             icon_dirs: Some(vec![
> ++                "/run/current-system/sw/share/icons/hicolor/scalable/apps".to_string(),
> ++                "/run/current-system/sw/share/icons/hicolor/48x48/apps".to_string(),
> ++                "/run/current-system/sw/share/pixmaps".to_string(),
> ++                "/home/YOURUSER/.nix-profile/share/icons/hicolor/scalable/apps".to_string(),

:+1: ok I think we can merge this after the next release since it'll be soon, just so everything is working
