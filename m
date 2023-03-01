From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-assume-role: init at 0.3.2
Date: Wed, 01 Mar 2023 01:09:56 +0000
Message-ID: <208952.rc1120994857@nixpkgs.nixlore.dev>
In-Reply-To: <208952.patch.6d8cb115c9b2@nixpkgs.nixlore.dev>
References: <208952@nixpkgs.nixlore.dev> <208952.patch.6d8cb115c9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208952#discussion_r1120994857
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-assume-role/default.nix b/pkgs/tools/admin/aws-assume-role/default.nix
> @@ -0,0 +1,35 @@
> +{ pkgs
> +, lib
> +, fetchFromGitHub
> +, fetchurl

This seems unused?
