From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalk: init at 0.5.4
Date: Tue, 01 Jun 2021 04:33:50 +0000
Message-ID: <125145.rc642774756@nixpkgs.nixlore.dev>
In-Reply-To: <125145.patch.9d753df87bc9@nixpkgs.nixlore.dev>
References: <125145@nixpkgs.nixlore.dev> <125145.patch.9d753df87bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125145#discussion_r642774756
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kalk/default.nix b/pkgs/tools/misc/kalk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    description = "A command line calculator";
> +    longDescription = ''
> +      A command line calculator that supports math-like syntax with user-defined
> +      variables, functions, derivation, integration, and complex numbers
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lovesegfault ];
> +    platforms = platforms.all;

Set by rustPlatform
