From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Wed, 02 Nov 2022 22:26:17 +0000
Message-ID: <198963.rc1012348800@nixpkgs.nixlore.dev>
In-Reply-To: <198963.rc1010963331@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.rc1010963331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1012348800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/nex/default.nix b/pkgs/development/tools/parsing/nex/default.nix
> @@ -0,0 +1,25 @@
> +{ buildGoPackage, fetchFromGitHub, lib }:
> +let
> +  rev = "1a3320dab988372f8910ccc838a6a7a45c8980ff";
> +in
> +buildGoPackage rec {

Oh, yeah then we can't use it. Probably best to add a very short comment that the question does not come up again.
