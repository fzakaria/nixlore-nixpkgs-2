From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Thu, 17 Dec 2020 03:13:28 +0000
Message-ID: <107077.rc544779937@nixpkgs.nixlore.dev>
In-Reply-To: <107077.rc544752736@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev> <107077.rc544752736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r544779937
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unused/default.nix b/pkgs/development/tools/unused/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, rustPackages_1_45, cmake }:
> +rustPackages_1_45.rustPlatform.buildRustPackage rec {

I think so, because comments are generally more durable than commit messages. (Honestly, I didn't think to check commit message, and if code moves it's hard to find the message.)

If this has been reported upstream, an issue link would be neat too.
