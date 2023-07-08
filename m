From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.canals: init at 0.2.2
Date: Sat, 08 Jul 2023 08:05:01 +0000
Message-ID: <242175.rc1257148374@nixpkgs.nixlore.dev>
In-Reply-To: <242175.patch.979ca9d70917@nixpkgs.nixlore.dev>
References: <242175@nixpkgs.nixlore.dev> <242175.patch.979ca9d70917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242175#discussion_r1257148374
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/canals/default.nix b/pkgs/development/python-modules/canals/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "deepset-ai";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-dF0bkY4DFJIovaseNiOLgF8lmha+njTTTzr2/4LzZEc=";
> +  };
> +
> +  disabled = pythonOlder "3.7";

Nit: Think this should be `pythonOlder "3.8"`.
