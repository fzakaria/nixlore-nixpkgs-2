From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mirage-block: init at 2.0.1
Date: Tue, 27 Oct 2020 09:30:42 +0000
Message-ID: <101825.rc512536058@nixpkgs.nixlore.dev>
In-Reply-To: <101825.rc512528963@nixpkgs.nixlore.dev>
References: <101825@nixpkgs.nixlore.dev> <101825.rc512528963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101825#discussion_r512536058
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-block/default.nix b/pkgs/development/ocaml-modules/mirage-block/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  useDune2 = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/mirage/mirage-block/releases/download/v${version}/mirage-block-v${version}.tbz";
> +    sha256 = "1wp8wmixaz9i2sbvq6nkx903lbnpdgb2w404pz1wk8kcg9p3ilcc";
> +  };
> +
> +  propagatedBuildInputs = [ cstruct lwt mirage-device ];

Yes I am.
