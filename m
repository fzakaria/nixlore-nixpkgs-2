From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Tue, 16 Aug 2022 16:29:44 +0000
Message-ID: <161805.rc947003262@nixpkgs.nixlore.dev>
In-Reply-To: <161805.rc946754027@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev> <161805.rc946754027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#discussion_r947003262
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
> @@ -0,0 +1,88 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, makeWrapper
> +, nodejs
> +, yarn
> +, yarn2nix-moretea
> +}: let

Oh yeah, that's a leftover from playing around with Yarn - you're right
