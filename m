From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.noannoyance: init at unstable
Date: Sun, 17 Jan 2021 18:42:49 +0000
Message-ID: <109658.rc559221460@nixpkgs.nixlore.dev>
In-Reply-To: <109658.rc559216349@nixpkgs.nixlore.dev>
References: <109658@nixpkgs.nixlore.dev> <109658.rc559216349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109658#discussion_r559221460
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/noannoyance/default.nix b/pkgs/desktops/gnome-3/extensions/noannoyance/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "noannoyance-unstable";
> +  version = "2021-01-17";

Ah I see.
