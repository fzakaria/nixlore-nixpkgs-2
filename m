From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cooltt: init at unstable-2021-05-25
Date: Thu, 03 Jun 2021 06:38:00 +0000
Message-ID: <124581.rc644524029@nixpkgs.nixlore.dev>
In-Reply-To: <124581.patch.ca4fd73af98d@nixpkgs.nixlore.dev>
References: <124581@nixpkgs.nixlore.dev> <124581.patch.ca4fd73af98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124581#discussion_r644524029
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cooltt/default.nix b/pkgs/development/ocaml-modules/cooltt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "RedPRL";
> +    repo = "cooltt";
> +    rev = "8ac06cbf7e05417d777f3ac6a471fe3576249f79";
> +    sha256 = "sha256-JBLNJaRuP/gwlg8RS3cpOpzxChOVKfmFulf5HKhhHh4=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cmdliner

`cmdliner` and `ppxlib` need not be propagated.
