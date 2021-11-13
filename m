From: "tanneberger" <tanneberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lingua-franca: init with 0.1.0
Date: Sat, 13 Nov 2021 10:43:43 +0000
Message-ID: <144794.rc748709857@nixpkgs.nixlore.dev>
In-Reply-To: <144794.rc747876592@nixpkgs.nixlore.dev>
References: <144794@nixpkgs.nixlore.dev> <144794.rc747876592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144794#discussion_r748709857
X-GitHub-Login: tanneberger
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

Tested on x86, aarch64 linux
