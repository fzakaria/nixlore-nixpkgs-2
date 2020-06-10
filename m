From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] red: init at 0bfb499
Date: Wed, 10 Jun 2020 12:50:07 +0000
Message-ID: <90035.rc438095383@nixpkgs.nixlore.dev>
In-Reply-To: <90035.rc438080268@nixpkgs.nixlore.dev>
References: <90035@nixpkgs.nixlore.dev> <90035.rc438080268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90035#discussion_r438095383
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/red/default.nix b/pkgs/tools/admin/red/default.nix
> @@ -0,0 +1,23 @@
> +{ buildGoModule, fetchFromGitHub, lib }:
> +
> +buildGoModule rec {
> +  pname = "red";
> +  version = "g${lib.substring 0 7 src.rev}";

Fixed
