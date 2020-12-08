From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slackcat: init at 1.6
Date: Tue, 08 Dec 2020 02:05:36 +0000
Message-ID: <96222.rc537976650@nixpkgs.nixlore.dev>
In-Reply-To: <96222.patch.661129cb45da@nixpkgs.nixlore.dev>
References: <96222@nixpkgs.nixlore.dev> <96222.patch.661129cb45da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96222#discussion_r537976650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slackcat/default.nix b/pkgs/tools/networking/slackcat/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {

Please use buildGoModule which does not require use to use a deps.nix.
