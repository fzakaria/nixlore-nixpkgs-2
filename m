From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.syslog-message: init at 1.1.0
Date: Wed, 30 Dec 2020 15:03:09 +0000
Message-ID: <107929.rc550224554@nixpkgs.nixlore.dev>
In-Reply-To: <107929.patch.6ebacefd0d18@nixpkgs.nixlore.dev>
References: <107929@nixpkgs.nixlore.dev> <107929.patch.6ebacefd0d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107929#discussion_r550224554
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/syslog-message/default.nix b/pkgs/development/ocaml-modules/syslog-message/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, astring, ptime, rresult, qcheck
> +}:
> +
> +buildDunePackage rec {
> +  pname = "syslog-message";
> +  version = "1.1.0";
> +
> +  minimumOCamlVersion = "4.03";

What’s the purpose of this line? The package fails to evaluate for OCaml < 4.04.
