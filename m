From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plik: init at 1.3.1
Date: Sat, 14 Nov 2020 01:51:01 +0000
Message-ID: <103705.rc523337075@nixpkgs.nixlore.dev>
In-Reply-To: <103705.patch.10fa80fd300c@nixpkgs.nixlore.dev>
References: <103705@nixpkgs.nixlore.dev> <103705.patch.10fa80fd300c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103705#discussion_r523337075
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/plikd.nix b/nixos/tests/plikd.nix
> @@ -0,0 +1,17 @@
> [...]
> +  };
> +
> +  machine = { ... }: let
> +  in {
> +    services.plikd.enable = true;
> +  };
> +
> +  testScript = ''

Bonus points if you upload and download a file.
