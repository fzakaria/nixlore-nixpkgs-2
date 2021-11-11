From: "GKasparov" <GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lingua-franca: init with 0.1.0
Date: Thu, 11 Nov 2021 23:15:24 +0000
Message-ID: <144794.rc747876592@nixpkgs.nixlore.dev>
In-Reply-To: <144794.patch.c7f2520b2a2e@nixpkgs.nixlore.dev>
References: <144794@nixpkgs.nixlore.dev> <144794.patch.c7f2520b2a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144794#discussion_r747876592
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lingua-franca/default.nix b/pkgs/development/compilers/lingua-franca/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    longDescription = ''
> +      Lingua Franca (LF) is a polyglot coordination language for concurrent
> +      and possibly time-sensitive applications ranging from low-level
> +      embedded code to distributed cloud and edge applications.
> +    '';
> +    homepage = "https://github.com/lf-lang/lingua-franca";
> +    license = licenses.bsd2;
> +    platforms = platforms.all;

Has this actually been built/tested on all platforms. On your check list it just says 
"Built on x86_64 linux"
