From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dose3: init 6.1
Date: Thu, 24 Jun 2021 18:24:57 +0000
Message-ID: <126721.rc658185303@nixpkgs.nixlore.dev>
In-Reply-To: <126721.rc658128928@nixpkgs.nixlore.dev>
References: <126721@nixpkgs.nixlore.dev> <126721.rc658128928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126721#discussion_r658185303
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dose3/default.nix b/pkgs/development/ocaml-modules/dose3/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    python39Packages.pyyaml   # Replaces: conf-python3-yaml
> +    dpkg                      # Replaces: conf-dpkg
> +  ];
> +  checkInputs = [
> +    odoc
> +    ounit
> +  ];
> +  doChecks = true;

I have extended the passthru.tests to other dependencies. I believe these tests are not run when building, only on CI. So it is less of problem to do this. As always, let me know if I did something stupid. :-)

And yes, tests are still failing. =/
