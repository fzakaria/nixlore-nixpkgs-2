From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.desktop-entry-lib: init at 3.1
Date: Sun, 15 Oct 2023 08:11:07 +0000
Message-ID: <260650.rc1359808372@nixpkgs.nixlore.dev>
In-Reply-To: <260650.rc1359805332@nixpkgs.nixlore.dev>
References: <260650@nixpkgs.nixlore.dev> <260650.rc1359805332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260650#discussion_r1359808372
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/desktop-entry-lib/default.nix b/pkgs/development/python-modules/desktop-entry-lib/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  # We could use fetchPypi, but then the tests won't run
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "JakobDev";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-+c+FuLv88wc4yVw3iyFFtfbocnWzTCIe2DS0SWoj+VI=";

Oh my, surprised I didn't catch that.
