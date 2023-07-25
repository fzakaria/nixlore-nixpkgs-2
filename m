From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localproxy: init at 3.1.0
Date: Tue, 25 Jul 2023 14:32:02 +0000
Message-ID: <245073.rc1273642020@nixpkgs.nixlore.dev>
In-Reply-To: <245073.patch.dc14a2a5129c@nixpkgs.nixlore.dev>
References: <245073@nixpkgs.nixlore.dev> <245073.patch.dc14a2a5129c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245073#discussion_r1273642020
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localproxy/default.nix b/pkgs/applications/networking/localproxy/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, pkgs, stdenv, fetchFromGitHub, cmake, openssl, protobuf3_19, catch2
> +, boost181, icu }:

One input per line.
