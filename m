From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.ansible-pylibssh: init at 1.1.0
Date: Wed, 23 Aug 2023 16:38:59 +0000
Message-ID: <247367.rc1303283086@nixpkgs.nixlore.dev>
In-Reply-To: <247367.patch.eee877117500@nixpkgs.nixlore.dev>
References: <247367@nixpkgs.nixlore.dev> <247367.patch.eee877117500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247367#discussion_r1303283086
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expandvars/default.nix b/pkgs/development/python-modules/expandvars/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ag54IeVf8atE+MoItQ0rLQHAdqm8l52pQEZ8t/EFxWU=";
> +  };

It's up to you, but you can feel free to use fetchFromGitHub to get the tests as well and run them. It's not as big of a deal here IMO as this package has few dependencies that can break it but I thought I'd mention it as an option.
