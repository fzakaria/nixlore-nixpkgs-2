From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] budgie: add plugin support, update default settings
Date: Sun, 23 Apr 2023 12:05:38 +0000
Message-ID: <227526.rc1174567734@nixpkgs.nixlore.dev>
In-Reply-To: <227526.patch.043340c046f5@nixpkgs.nixlore.dev>
References: <227526@nixpkgs.nixlore.dev> <227526.patch.043340c046f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227526#discussion_r1174567734
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-analogue-clock-applet/default.nix b/pkgs/desktops/budgie/budgie-analogue-clock-applet/default.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, meson
> +, ninja
> +, pkg-config
> +, vala
> +, budgie

We can probably be more specific here (the buildInput needs upd accordingly)
```suggestion
, budgie-desktop
```
