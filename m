From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Sat, 01 Oct 2022 21:47:05 +0000
Message-ID: <184511.rc985148225@nixpkgs.nixlore.dev>
In-Reply-To: <184511.rc962338570@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.rc962338570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r985148225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
> @@ -0,0 +1,45 @@
> [...]
> +
> +# The driver version required for the specific Playwright version we have is
> +# hard-coded here:
> +# https://github.com/microsoft/playwright-python/blob/v1.25.1/setup.py#L33
> +# Most of the time, this should be the latest stable release of the Node-based
> +# Playwright version, but that isn't a guarantee, so this needs to be specified
> +# as well:
> +DRIVER_VERSION="1.25.0"

Can we parse that we sed/grep from https://github.com/microsoft/playwright-python/blob/8f55a0ee3df97e6297f52147213c75eea51b12fd/setup.py#L33 instead of execing python?
