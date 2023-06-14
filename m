From: "fwc" <fwc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Wed, 14 Jun 2023 17:35:42 +0000
Message-ID: <237770.rc1229959745@nixpkgs.nixlore.dev>
In-Reply-To: <237770.rc1229876073@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.rc1229876073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1229959745
X-GitHub-Login: fwc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enochecker_test/default.nix b/pkgs/development/python-modules/enochecker_test/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pytest
> +    requests
> +    tomli
> +    typish
> +    urllib3
> +  ];
> +
> +  doCheck = false;

So I'd move the folder with the `default.nix` into e.g. `/pkgs/development/tools/` and move the `enochecker_test` decl to `all-packages.nix`?

Or how about I simply add a toplevel entry like [this one](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/top-level/all-packages.nix#L8586)?
