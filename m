From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-protoc-plugin: init at 4.3.1
Date: Sat, 12 Aug 2023 09:32:04 +0000
Message-ID: <248155.rc1292181761@nixpkgs.nixlore.dev>
In-Reply-To: <248155.rc1291741549@nixpkgs.nixlore.dev>
References: <248155@nixpkgs.nixlore.dev> <248155.rc1291741549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248155#discussion_r1292181761
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix b/pkgs/development/ocaml-modules/ocaml-protoc-plugin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    ppx_deriving_yojson
> +    re
> +    dune-site
> +    ppx_expect
> +    protobuf
> +  ];
> +  doCheck = true;
> +  nativeCheckInputs = [ protobuf ];

Indeed, I just checked. Yesterday, when I did the search, I got no results. Probably VS Code was having an issue.

Therefore, ignore my feedback here.
