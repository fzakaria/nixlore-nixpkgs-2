From: "frobware" <frobware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trurl: init at 0.3
Date: Wed, 05 Apr 2023 08:55:25 +0000
Message-ID: <224526.rc1158228230@nixpkgs.nixlore.dev>
In-Reply-To: <224526.patch.453c8f415789@nixpkgs.nixlore.dev>
References: <224526@nixpkgs.nixlore.dev> <224526.patch.453c8f415789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224526#discussion_r1158228230
X-GitHub-Login: frobware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchFromGitHub, runCommand, curl, perl }:

Is `runCommand` required here? I tried it without and I'm able to build successfully.
