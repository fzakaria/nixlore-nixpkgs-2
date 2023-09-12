From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mcuuid: init at 1.1.0
Date: Tue, 12 Sep 2023 14:46:06 +0000
Message-ID: <254444.rc1323159053@nixpkgs.nixlore.dev>
In-Reply-To: <254444.patch.f84fcfd04b4b@nixpkgs.nixlore.dev>
References: <254444@nixpkgs.nixlore.dev> <254444.patch.f84fcfd04b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254444#discussion_r1323159053
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcuuid/default.nix b/pkgs/development/python-modules/mcuuid/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-YwM7CdZVXpUXKXUzFL3AtoDhekLDIvZ/q8taLsHihNk=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  doCheck = false;

Can you add a reason for disabling the test?
