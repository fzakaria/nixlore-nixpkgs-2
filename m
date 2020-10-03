From: "meatcar" <meatcar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlite-utils: init at 2.22
Date: Sat, 03 Oct 2020 19:00:58 +0000
Message-ID: <99359.rc499173271@nixpkgs.nixlore.dev>
In-Reply-To: <99359.rc498907110@nixpkgs.nixlore.dev>
References: <99359@nixpkgs.nixlore.dev> <99359.rc498907110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99359#discussion_r499173271
X-GitHub-Login: meatcar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pytest
> +    pytestrunner
> +    black
> +  ];
> +
> +  checkPhase = ''
> +    pytest
> +  '';

Thanks, didn't know about `pytestCheckHook`, change applied.
