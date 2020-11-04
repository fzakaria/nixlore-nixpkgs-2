From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Wed, 04 Nov 2020 15:59:11 +0000
Message-ID: <102764.rc517450176@nixpkgs.nixlore.dev>
In-Reply-To: <102764.patch.efa1a8b5c43a@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.patch.efa1a8b5c43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r517450176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pass-secret-service/default.nix b/pkgs/applications/misc/pass-secret-service/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    cryptography
> +    dbus-next
> +    decorator
> +    pypass
> +    secretstorage
> +  ];
> +
> +  # It seemed difficult to get the tests working..

Can you also add why it is difficult?
