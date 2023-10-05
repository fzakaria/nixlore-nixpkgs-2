From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-lisp: init at 2022-08-18
Date: Thu, 05 Oct 2023 05:11:28 +0000
Message-ID: <242101.rc1346791701@nixpkgs.nixlore.dev>
In-Reply-To: <242101.rc1346790525@nixpkgs.nixlore.dev>
References: <242101@nixpkgs.nixlore.dev> <242101.rc1346790525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242101#discussion_r1346791701
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lambda-lisp/default.nix b/pkgs/development/interpreters/lambda-lisp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  version = s.lambdaLispVersion;
> +  src = s.src;
> +  flatSrc = s.flatSrc;
> +  blcSrc = s.blcSrc;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make -j $NIX_BUILD_CORES $makeFlags

I'm honestly not, should I just try to remove the `make` line here?
