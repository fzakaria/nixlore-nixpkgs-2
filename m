From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt, nex: init at unstable
Date: Tue, 01 Nov 2022 22:37:21 +0000
Message-ID: <198963.rc1010965498@nixpkgs.nixlore.dev>
In-Reply-To: <198963.rc1010963331@nixpkgs.nixlore.dev>
References: <198963@nixpkgs.nixlore.dev> <198963.rc1010963331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198963#discussion_r1010965498
X-GitHub-Login: urandom2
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

upstream does not check in a `go.mod`; please advise
