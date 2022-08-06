From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{cryptolyzer,cryptoparser}: init at {0.8.1,0.8.0}
Date: Sat, 06 Aug 2022 22:32:11 +0000
Message-ID: <185456.rc939581808@nixpkgs.nixlore.dev>
In-Reply-To: <185456.patch.0081536ce57b@nixpkgs.nixlore.dev>
References: <185456@nixpkgs.nixlore.dev> <185456.patch.0081536ce57b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185456#discussion_r939581808
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    attrs
> +    six
> +    urllib3
> +    cryptoparser
> +    requests
> +  ];
> +
> +  doCheck = false; # Tests require networking

Could still add a `pythonImportsCheck`.
