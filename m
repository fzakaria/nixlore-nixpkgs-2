From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maestral-gui: 1.3.1 -> 1.4.2
Date: Wed, 17 Feb 2021 20:24:27 +0000
Message-ID: <113211.rc577919188@nixpkgs.nixlore.dev>
In-Reply-To: <113211.rc577914825@nixpkgs.nixlore.dev>
References: <113211@nixpkgs.nixlore.dev> <113211.rc577914825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113211#discussion_r577919188
X-GitHub-Login: SFrijters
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

Done.
