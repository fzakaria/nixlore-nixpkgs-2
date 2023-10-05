From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-lisp: init at 2022-08-18
Date: Thu, 05 Oct 2023 05:04:54 +0000
Message-ID: <242101.rc1346787416@nixpkgs.nixlore.dev>
In-Reply-To: <242101.rc1346777212@nixpkgs.nixlore.dev>
References: <242101@nixpkgs.nixlore.dev> <242101.rc1346777212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242101#discussion_r1346787416
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lambda-lisp/default.nix b/pkgs/development/interpreters/lambda-lisp/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      encoding, and strings are encoded as a list of characters with lists expressed as
> +      lambdas in the Mogensen-Scott encoding, so the entire computation process solely
> +      consists of the beta-reduction of lambda terms, without introducing any
> +      non-lambda-type object.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ cafkafk ];
> +    platforms = platforms.unix;

The readme has

> The BLC interpreter tromp may not compile on a Mac with the defualt gcc (which is actually an alias of clang). Details are provided below.

so maybe gccStdenv could work
