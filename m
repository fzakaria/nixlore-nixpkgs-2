From: "bhootd" <bhootd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] promise_jsoo: init at 0.3.1
Date: Mon, 22 Aug 2022 10:19:45 +0000
Message-ID: <172194.rc951265160@nixpkgs.nixlore.dev>
In-Reply-To: <172194.rc879835220@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev> <172194.rc879835220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194#discussion_r951265160
X-GitHub-Login: bhootd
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

Understood. `promise_jsoo` should work standalone.
