From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 02 Jun 2021 01:43:17 +0000
Message-ID: <124055.rc643592962@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r643592962
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/plausible.nix b/nixos/tests/plausible.nix
> @@ -0,0 +1,46 @@
> [...]
> +      adminUser = {
> +        email = "admin@example.org";
> +        passwordFile = "${pkgs.writeText "pwd" "foobar"}";
> +        activate = true;
> +      };
> +      server = {
> +        baseUrl = "http://localhost:8000";
> +        secretKeybaseFile = "${pkgs.writeText "dont-try-this-at-home" "nannannannannannannannannannannannannannannannannannannan_batman!"}";

❤️
