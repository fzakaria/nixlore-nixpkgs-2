From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: use jdk11
Date: Wed, 09 Dec 2020 18:53:53 +0000
Message-ID: <106462.rc539562727@nixpkgs.nixlore.dev>
In-Reply-To: <106462.rc539559851@nixpkgs.nixlore.dev>
References: <106462@nixpkgs.nixlore.dev> <106462.rc539559851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106462#discussion_r539562727
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10322,7 +10322,9 @@ in
>    clisp = callPackage ../development/interpreters/clisp { };
>    clisp-tip = callPackage ../development/interpreters/clisp/hg.nix { };
>  
> -  clojure = callPackage ../development/interpreters/clojure { };
> +  clojure = callPackage ../development/interpreters/clojure {
> +    jdk = jdk11;

Good idea to add a comment, thanks!
