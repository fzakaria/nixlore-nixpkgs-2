From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 14 Sep 2023 19:00:26 +0000
Message-ID: <255023.rc1326400257@nixpkgs.nixlore.dev>
In-Reply-To: <255023.rc1326219335@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev> <255023.rc1326219335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#discussion_r1326400257
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale-nginx-auth/package.nix b/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv, buildGoModule, fetchFromGitHub, makeWrapper }:

thanks for the catch, forgot about this one in the end :)
