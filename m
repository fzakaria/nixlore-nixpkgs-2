From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Fri, 06 Nov 2020 11:02:11 +0000
Message-ID: <102764.rc518679249@nixpkgs.nixlore.dev>
In-Reply-To: <102764.rc518657325@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.rc518657325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r518679249
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    pexpect
> +  ] ++ stdenv.lib.optionals (pythonOlder "3.4") enum34;
> +
> +  checkInputs = [ nose ];
> +
> +  # Configuration so that the tests work
> +  preCheck = ''
> +    HOME=$TEMP ${git}/bin/git config --global user.email "you@example.com"

Haha, I like this! :grinning:
