From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwto: init at 0.3.0
Date: Fri, 21 Aug 2020 11:05:01 +0000
Message-ID: <95173.rc474629240@nixpkgs.nixlore.dev>
In-Reply-To: <95173.rc474622681@nixpkgs.nixlore.dev>
References: <95173@nixpkgs.nixlore.dev> <95173.rc474622681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95173#discussion_r474629240
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/jwto/default.nix b/pkgs/development/ocaml-modules/jwto/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = {
> +    homepage = "https://github.com/sporto/jwto";
> +    description = "JSON Web Tokens (JWT) for OCaml";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Zimmi48 jtcoolen ];

Thanks for the clarification.
