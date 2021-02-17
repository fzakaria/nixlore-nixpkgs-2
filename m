From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maestral-gui: 1.3.1 -> 1.4.2
Date: Wed, 17 Feb 2021 20:17:06 +0000
Message-ID: <113211.rc577914825@nixpkgs.nixlore.dev>
In-Reply-To: <113211.patch.f9e53c5ad6e5@nixpkgs.nixlore.dev>
References: <113211@nixpkgs.nixlore.dev> <113211.patch.f9e53c5ad6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113211#discussion_r577914825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/desktop-notifier/default.nix b/pkgs/development/python-modules/desktop-notifier/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    packaging
> +  ] ++ lib.optionals (pythonOlder "3.9") [
> +    importlib-resources
> +  ] ++ lib.optionals stdenv.isLinux [
> +    dbus-next
> +  ];
> +
> +  doCheck = false;

Please add a comment why tests are disabled.
