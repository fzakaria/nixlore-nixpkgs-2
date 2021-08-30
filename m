From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2l: init at 1.2.2
Date: Mon, 30 Aug 2021 19:25:41 +0000
Message-ID: <136199.rc698747321@nixpkgs.nixlore.dev>
In-Reply-To: <136199.rc698659022@nixpkgs.nixlore.dev>
References: <136199@nixpkgs.nixlore.dev> <136199.rc698659022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136199#discussion_r698747321
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/oauth2l/default.nix b/pkgs/tools/security/oauth2l/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildGoPackage, fetchFromGitHub, ... }:
> +
> +let version = "1.2.2"; in
> +
> +buildGoPackage {

oops! sure, thanks for the catch- this absolutely was just a template pulled from the closest simplest go build.

thanks for paying attention!
