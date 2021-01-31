From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: init at 0.1.4
Date: Sun, 31 Jan 2021 22:53:23 +0000
Message-ID: <111151.rc567497530@nixpkgs.nixlore.dev>
In-Reply-To: <111151.rc566954489@nixpkgs.nixlore.dev>
References: <111151@nixpkgs.nixlore.dev> <111151.rc566954489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111151#discussion_r567497530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, lib, fetchurl, unzip }:
> +let

I think [`5a0375b` (#111151)](https://github.com/NixOS/nixpkgs/pull/111151/commits/5a0375bb66ad4ebfcd99f775df7e5071770a99a6) is the cleanest way but I thought it could be resolved more cleanly. Do what you want. The difference is marginally-
