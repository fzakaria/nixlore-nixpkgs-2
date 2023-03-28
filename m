From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Tue, 28 Mar 2023 21:46:26 +0000
Message-ID: <222524.rc1151182311@nixpkgs.nixlore.dev>
In-Reply-To: <222524.rc1148617192@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev> <222524.rc1148617192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1151182311
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-random-test/default.nix b/pkgs/development/ocaml-modules/mirage-random-test/default.nix
> @@ -9,7 +12,7 @@ buildDunePackage rec {
>    minimumOCamlVersion = "4.06";
>  
>    # due to cstruct

In this particular case, there was a change that might of made the comment redundant, but GitHub doesn't seem to show that correctly any longer.
