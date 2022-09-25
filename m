From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Sun, 25 Sep 2022 13:49:36 +0000
Message-ID: <180469.rc979409906@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc974274386@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc974274386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r979409906
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,89 @@
> +{ lib, fetchFromGitHub, buildGoModule, installShellFiles, fetchurl }:
> +
> +buildGoModule rec {

It has no support for the new format, indeed!
