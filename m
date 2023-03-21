From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Tue, 21 Mar 2023 01:40:20 +0000
Message-ID: <222254.rc1142820770@nixpkgs.nixlore.dev>
In-Reply-To: <222254.rc1142820270@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev> <222254.rc1142820270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#discussion_r1142820770
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +with python3.pkgs;
> +
> +buildPythonPackage rec {

I'm not sure, I can change it if this is preferred.
