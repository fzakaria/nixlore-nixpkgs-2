From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-factoryboy: init at 2.0.3
Date: Mon, 01 Jun 2020 16:21:17 +0000
Message-ID: <89248.rc433343570@nixpkgs.nixlore.dev>
In-Reply-To: <89248.patch.ca175376602b@nixpkgs.nixlore.dev>
References: <89248@nixpkgs.nixlore.dev> <89248.patch.ca175376602b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89248#discussion_r433343570
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-factoryboy/default.nix b/pkgs/development/python-modules/pytest-factoryboy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    pytest -vv -l --pep8 --ignore docs
> +  '';
> +
> +  propagatedBuildInputs = with pythonPackages; [ pytest inflection factory_boy ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Integration of factory_boy into the pytest runner.";
> +    homepage = "https://github.com/pytest-dev/pytest-factoryboy";

```suggestion
    homepage = "https://factoryboy.readthedocs.io/";
```
If you want to keep the GitHub, then add it as ``downloadPage = "https://github.com/pytest-dev/pytest-factoryboy/releases";``
