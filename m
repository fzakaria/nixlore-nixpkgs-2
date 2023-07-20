From: "EtienneBruines" <EtienneBruines@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_5: 1.5.6 -> 1.5.7
Date: Thu, 20 Jul 2023 09:15:10 +0000
Message-ID: <244361.rc1269182441@nixpkgs.nixlore.dev>
In-Reply-To: <244361.rc1269180729@nixpkgs.nixlore.dev>
References: <244361@nixpkgs.nixlore.dev> <244361.rc1269180729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244361#discussion_r1269182441
X-GitHub-Login: EtienneBruines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
> @@ -75,11 +75,11 @@ rec {
>      passthru.tests.nomad = nixosTests.nomad;
>    };
>  
> -  nomad_1_5 = generic {
> + nomad_1_5 = generic {

:facepalm: Thank you! I totally missed that one. Now I get what you meant with the indent. Fixed.
