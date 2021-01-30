From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orchis: init at 2021-01-22
Date: Sat, 30 Jan 2021 20:14:17 +0000
Message-ID: <111347.rc567309295@nixpkgs.nixlore.dev>
In-Reply-To: <111347.patch.d6273c4397d0@nixpkgs.nixlore.dev>
References: <111347@nixpkgs.nixlore.dev> <111347.patch.d6273c4397d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111347#discussion_r567309295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/orchis/default.nix b/pkgs/data/themes/orchis/default.nix
> @@ -0,0 +1,35 @@
> +{ accentColor ? "blue"
> +, lib, stdenv, fetchFromGitHub, gtk3, gnome-themes-extra, gtk-engine-murrine }:

```suggestion
{ lib, stdenv, fetchFromGitHub, gtk3, gnome-themes-extra, gtk-engine-murrine
, accentColor ? "blue" }:
```

options are usually at the end of inputs.
