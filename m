From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: correctly install and point to `websockify`
Date: Thu, 29 Sep 2022 22:59:07 +0000
Message-ID: <188901.rc984082692@nixpkgs.nixlore.dev>
In-Reply-To: <188901.rc982989836@nixpkgs.nixlore.dev>
References: <188901@nixpkgs.nixlore.dev> <188901.rc982989836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188901#discussion_r984082692
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/novnc/default.nix b/pkgs/applications/networking/novnc/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub }:
> +{ lib, pkgs, stdenv, substituteAll, fetchFromGitHub }:

Done.
