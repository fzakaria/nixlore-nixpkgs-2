From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: Use appropriate targetPlatform
Date: Fri, 12 Mar 2021 19:09:21 +0000
Message-ID: <115296.rc593388559@nixpkgs.nixlore.dev>
In-Reply-To: <115296.rc588966403@nixpkgs.nixlore.dev>
References: <115296@nixpkgs.nixlore.dev> <115296.rc588966403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115296#discussion_r593388559
X-GitHub-Login: Ericson2314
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

I think you made the right call and it should be.
