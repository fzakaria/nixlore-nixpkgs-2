From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] concord: init at 2.2.0
Date: Wed, 01 Feb 2023 05:36:48 +0000
Message-ID: <213598.rc1092783421@nixpkgs.nixlore.dev>
In-Reply-To: <213598.rc1090868785@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev> <213598.rc1090868785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598#discussion_r1092783421
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
> @@ -1,8 +1,4 @@
> -{ stdenv
> -, lib
> -, fetchFromGitHub
> -, curl
> -}:
> +{ stdenv, lib, fetchFromGitHub, curl }:

👆
