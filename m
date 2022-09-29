From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: correctly install and point to `websockify`
Date: Thu, 29 Sep 2022 01:41:04 +0000
Message-ID: <188901.rc982989836@nixpkgs.nixlore.dev>
In-Reply-To: <188901.patch.13cc17cc53ea@nixpkgs.nixlore.dev>
References: <188901@nixpkgs.nixlore.dev> <188901.patch.13cc17cc53ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188901#discussion_r982989836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/novnc/default.nix b/pkgs/applications/networking/novnc/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub }:
> +{ lib, pkgs, stdenv, substituteAll, fetchFromGitHub }:

Never ever use `pkgs`. Be explicit, list the dependencies you want.
