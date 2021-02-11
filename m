From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 11 Feb 2021 23:35:48 +0000
Message-ID: <112477.rc574901506@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc574695184@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc574695184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r574901506
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -1,100 +1,70 @@
> [...]
> +      dontInstall = true;
> +
> +      passthru = {
> +        packageName = name;
> +        env = shell self;
> +      };
> +    });
> +in pkg lib.fix

I just copied that from before. I have to say I'm not sure. I tested both ways and it doesn't seem to make a difference. We'll have to ask somebody more knowledgeable here.
