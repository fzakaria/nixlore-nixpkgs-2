From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamline: init at 1.2
Date: Thu, 27 Oct 2022 08:31:29 +0000
Message-ID: <198020.rc1006562773@nixpkgs.nixlore.dev>
In-Reply-To: <198020.patch.e091b8ebb8b7@nixpkgs.nixlore.dev>
References: <198020@nixpkgs.nixlore.dev> <198020.patch.e091b8ebb8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198020#discussion_r1006562773
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamline/default.nix b/pkgs/development/ocaml-modules/ocamline/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "1.2";
> +  src = fetchFromGitHub {
> +    owner = "chrisnevers";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "Sljm/Bfr2Eo0d75tmJRuWUkkfHUYQ0g27+FzXBePnVg=";
> +  };
> +  useDune2 = true;

This line is redundant (and `useDune2` is deprecated).
