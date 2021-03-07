From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: Use appropriate targetPlatform
Date: Sun, 07 Mar 2021 03:35:51 +0000
Message-ID: <115296.rc588966403@nixpkgs.nixlore.dev>
In-Reply-To: <115296.patch.663869026189@nixpkgs.nixlore.dev>
References: <115296@nixpkgs.nixlore.dev> <115296.patch.663869026189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115296#discussion_r588966403
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -50,7 +50,7 @@ let
>        # - If you run:
>        #     ruby -e "puts RbConfig::CONFIG['configure_args']"
>        # - In:
> -      #     $out/${passthru.libPath}/${stdenv.targetPlatform.system}/rbconfig.rb
> +      #     $out/${passthru.libPath}/${stdenv.hostPlatform.system}/rbconfig.rb

I'm not positive if this comment required updating.
