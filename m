From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dose3: init 6.1
Date: Thu, 24 Jun 2021 22:00:47 +0000
Message-ID: <126721.rc658311969@nixpkgs.nixlore.dev>
In-Reply-To: <126721.rc658251014@nixpkgs.nixlore.dev>
References: <126721@nixpkgs.nixlore.dev> <126721.rc658251014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126721#discussion_r658311969
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/stdlib-shims/default.nix b/pkgs/development/ocaml-modules/stdlib-shims/default.nix
> @@ -10,6 +10,9 @@ buildDunePackage rec {
>    useDune2 = lib.versionAtLeast ocaml.version "4.08";
>    minimumOCamlVersion = "4.02";
>    doCheck = true;
> +
> +  passthru.tests = { inherit dose3; };

I have removed all `passthru.tests` and cleaned-up `cudf`.
Enabling testing didn't go well, even partial.
