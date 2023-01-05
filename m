From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thefuzz: init at 0.19.0
Date: Thu, 05 Jan 2023 22:19:52 +0000
Message-ID: <209085.rc1062944309@nixpkgs.nixlore.dev>
In-Reply-To: <209085.rc1061878746@nixpkgs.nixlore.dev>
References: <209085@nixpkgs.nixlore.dev> <209085.rc1061878746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209085#discussion_r1062944309
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thefuzz/default.nix b/pkgs/development/python-modules/thefuzz/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.19.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-b3Em2y8silQhKwXjp0DkX0KRxJfXXSB1Fyj2Nbt0qj0=";
> +  };
> +
> +  propagatedBuildInputs = [ python-Levenshtein ];

I think that `thefuzz` should work the same way as `fuzzywuzzy and if most user would enable it anyway then it makes perfect sense to enable it by default.
