From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itchiodl: init at 2.1.2
Date: Thu, 26 Jan 2023 02:19:58 +0000
Message-ID: <212632.rc1087377767@nixpkgs.nixlore.dev>
In-Reply-To: <212632.patch.99deccdceca7@nixpkgs.nixlore.dev>
References: <212632@nixpkgs.nixlore.dev> <212632.patch.99deccdceca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212632#discussion_r1087377767
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itchiodl/default.nix b/pkgs/games/itchiodl/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-U9oLrocwVdTqTQ26/MMiYO++yFGdOjnn8g+ea1jCl/A=";
> +  };
> +
> +  format = "pyproject";
> +
> +  nativeBuildInputs = [
> +    python3Packages.poetry

`error: poetry was promoted to a top-level attribute, use poetry-core to build Python packages`
