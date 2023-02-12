From: "pkosel" <pkosel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scholarly: init at 1.7.11
Date: Sun, 12 Feb 2023 00:45:52 +0000
Message-ID: <213052.rc1103716408@nixpkgs.nixlore.dev>
In-Reply-To: <213052.rc1101842252@nixpkgs.nixlore.dev>
References: <213052@nixpkgs.nixlore.dev> <213052.rc1101842252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213052#discussion_r1103716408
X-GitHub-Login: pkosel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scholarly/default.nix b/pkgs/development/python-modules/scholarly/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  propagatedBuildInputs = [
> +    arrow
> +    beautifulsoup4
> +    bibtexparser
> +    deprecated
> +    fake-useragent
> +    free-proxy
> +    httpx

This should work. It does for me locally, though. I think with the `buildPythonPackage` function, specifying that the packages are from the python package set is not necessary. Also see other python packages.
