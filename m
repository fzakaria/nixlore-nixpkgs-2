From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Thu, 18 Mar 2021 16:35:17 +0000
Message-ID: <116758.rc597050909@nixpkgs.nixlore.dev>
In-Reply-To: <116758.patch.739df9658847@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev> <116758.patch.739df9658847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#discussion_r597050909
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,67 +1,106 @@
> [...]
> -     # Bundler tries to create this directory
> -     mkdir -pv $out/${passthru.gemPath}
> -     mkdir -p $out/nix-support
> -     cat > $out/nix-support/setup-hook <<EOF
> -       addGemPath() {
> -         addToSearchPath GEM_PATH \$1/${passthru.gemPath}
> -       }
> +    installPhase = ''

Install phase remains unchanged.
