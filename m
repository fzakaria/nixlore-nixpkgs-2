From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwd: init at 0.3
Date: Sun, 19 Mar 2023 16:17:08 +0000
Message-ID: <221929.rc1141404393@nixpkgs.nixlore.dev>
In-Reply-To: <221929.rc1141330494@nixpkgs.nixlore.dev>
References: <221929@nixpkgs.nixlore.dev> <221929.rc1141330494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221929#discussion_r1141404393
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwd/default.nix b/pkgs/development/ocaml-modules/lwd/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  duneVersion = "3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/let-def/lwd/releases/download/v${version}/lwd-${version}.tbz";
> +    sha256 = "sha256-H/vyW2tn2OBuWwcmPs8NcINXgFe93MSxRd8dzeoXARI=";
> +  };
> +
> +  buildInputs = [ seq ];

What do you mean? When moving `seq` from `buildInputs` to `propagatedBuildInputs` in the `lwd` package, then `lwd` fails to build and the error is what you wrote?
