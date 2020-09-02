From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black-macchiato: init at 1.3.0
Date: Wed, 02 Sep 2020 23:20:47 +0000
Message-ID: <96976.rc482593433@nixpkgs.nixlore.dev>
In-Reply-To: <96976.rc482586757@nixpkgs.nixlore.dev>
References: <96976@nixpkgs.nixlore.dev> <96976.rc482586757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96976#discussion_r482593433
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.3.0";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner  = "wbolster";
> +    repo   = pname;
> +    rev    = "version";

since version is a string to begin with, we don't have to interpolate it, we can just pass the version variable to rev
