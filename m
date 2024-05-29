From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blade-formatter: init at 1.41.1
Date: Wed, 29 May 2024 22:21:12 +0000
Message-ID: <260000.rc1619535052@nixpkgs.nixlore.dev>
In-Reply-To: <260000.patch.6fe3f6bf8418@nixpkgs.nixlore.dev>
References: <260000@nixpkgs.nixlore.dev> <260000.patch.6fe3f6bf8418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260000#discussion_r1619535052
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blade-formatter/package.nix b/pkgs/by-name/bl/blade-formatter/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +mkYarnPackage rec {
> +  pname = "blade-formatter";
> +  version = "1.38.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "shufo";
> +    repo = pname;

Replace it with "blade-formatter".
