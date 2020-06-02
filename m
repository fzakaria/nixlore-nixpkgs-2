From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-factoryboy: init at 2.0.3
Date: Tue, 02 Jun 2020 13:01:29 +0000
Message-ID: <89248.rc433856346@nixpkgs.nixlore.dev>
In-Reply-To: <89248.patch.ca175376602b@nixpkgs.nixlore.dev>
References: <89248@nixpkgs.nixlore.dev> <89248.patch.ca175376602b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89248#discussion_r433856346
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-factoryboy/default.nix b/pkgs/development/python-modules/pytest-factoryboy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pytestCheckHook
> +, pytest
> +, inflection
> +, factory_boy
> +, pytestcache
> +, pytestcov
> +, pytestpep8
> +, mock

My personal preference is to separate ``checkInputs`` from ``propagatedBuildInputs`` for python packages in this list, but either way is fine.
