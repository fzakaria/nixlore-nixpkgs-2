From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickup: init at 3.1.2
Date: Mon, 02 Jan 2023 16:49:29 +0000
Message-ID: <208733.rc1060128042@nixpkgs.nixlore.dev>
In-Reply-To: <208733.rc1059978408@nixpkgs.nixlore.dev>
References: <208733@nixpkgs.nixlore.dev> <208733.rc1059978408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208733#discussion_r1060128042
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/clickup/default.nix b/pkgs/applications/office/clickup/default.nix
> @@ -0,0 +1,69 @@
> +{ lib, stdenv, fetchurl, appimageTools, makeWrapper, undmg, unzip }:
> +
> +let
> +  inherit (stdenv.hostPlatform) system;
> +  pname = "clickup";
> +  name = "clickup-desktop";
> +  appname = "ClickUp";
> +  version = "2.0.23";

I updated the PR to target the official download links as sources. This way I was able to also add aupport for aarch64-darwin. PR is ready for review.
