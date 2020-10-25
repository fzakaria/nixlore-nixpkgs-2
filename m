From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: make the build reproducible
Date: Sun, 25 Oct 2020 15:03:13 +0000
Message-ID: <101655.rc511608308@nixpkgs.nixlore.dev>
In-Reply-To: <101655.patch.7aee32121aab@nixpkgs.nixlore.dev>
References: <101655@nixpkgs.nixlore.dev> <101655.patch.7aee32121aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101655#discussion_r511608308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -108,6 +108,8 @@ let
>            sed -i configure.ac -e '/config.guess/d'
>            cp --remove-destination ${config}/config.guess tool/
>            cp --remove-destination ${config}/config.sub tool/
> +          # Make the build reproducible for ruby <= 2.7

Maybe add a link to the line on GitHub? Makes retracing this line easier.

https://github.com/ruby/io-console/blob/928125107ae6c167e61edb1c24e0880cb8c52d1f/io-console.gemspec#L8
