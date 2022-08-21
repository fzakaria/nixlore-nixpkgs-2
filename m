From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] promise_jsoo: init at 0.3.1
Date: Sun, 21 Aug 2022 05:34:11 +0000
Message-ID: <172194.rc950789611@nixpkgs.nixlore.dev>
In-Reply-To: <172194.rc879835220@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev> <172194.rc879835220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194#discussion_r950789611
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = [
> +    js_of_ocaml
> +    ppxlib
> +    js_of_ocaml-ppx
> +    gen_js_api
> +  ];
> +  propagatedBuildInputs = [ ojs ];

I think that both `ojs` and `js_of_ocaml` must be added to `propagatedBuildInputs`. Did you try to use this package?
