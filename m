From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Thu, 29 Sep 2022 17:21:04 +0000
Message-ID: <191231.rc983834910@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc982797359@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc982797359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r983834910
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/birdsitelive.nix b/nixos/tests/birdsitelive.nix
> @@ -0,0 +1,118 @@
> [...]
> +    };
> +  };
> +
> +  testScript = { nodes, ... }: ''
> +    start_all()
> +    birdsitelive.succeed(('echo F2SkZ6NNhuNjgbRVPHbYsOsJXpxKlCJxzS5xhkkw9RXuKq4hLL'
> +      ' | tr g5cd3Y1GroT9k42iPnK6sqHBfwSjuIVv0XAxtFNCQDUpLWzElORyZMaehJ8mb7'
> +      ' 0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz'

> networking is for host ip networking. You want to move this under services

Moved it from `services/networking` to `services/web-apps` where most of the other ActivityPub implementations reside.
