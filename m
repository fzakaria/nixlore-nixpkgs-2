From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbin: init at 0.1.4
Date: Fri, 11 Nov 2022 13:05:21 +0000
Message-ID: <200195.rc1020202503@nixpkgs.nixlore.dev>
In-Reply-To: <200195.rc1017114523@nixpkgs.nixlore.dev>
References: <200195@nixpkgs.nixlore.dev> <200195.rc1017114523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200195#discussion_r1020202503
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bbin/default.nix b/pkgs/development/tools/bbin/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/babashka/bbin";
> +    description = "Install any Babashka script or project with one command";
> +    license = licenses.mit;
> +    platforms = babashka.meta.platforms;

It's definitely shorter, but I'd argue about more elegant.
The other way the attrnames are easier to see, imho.
