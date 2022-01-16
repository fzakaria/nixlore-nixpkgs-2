From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giara: 0.3 -> 1.0
Date: Sun, 16 Jan 2022 09:19:10 +0000
Message-ID: <155137.rc785412313@nixpkgs.nixlore.dev>
In-Reply-To: <155137.patch.a59d23e2b2ec@nixpkgs.nixlore.dev>
References: <155137@nixpkgs.nixlore.dev> <155137.patch.a59d23e2b2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155137#discussion_r785412313
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/giara/default.nix b/pkgs/applications/networking/giara/default.nix
> @@ -6,17 +6,19 @@
>  , ninja
>  , python3
>  , wrapGAppsHook
> -, gtk3
> +, gtk4

Haven't tested yet, but maybe we need to fetchpatch https://gitlab.gnome.org/World/giara/-/commit/6204427f8b8e3d8c72b669717a3f129ffae401d9.patch because the dependency declared in 1.0 seems to be wrong.
