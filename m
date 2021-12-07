From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdownify: init at 0.10.1
Date: Tue, 07 Dec 2021 17:33:32 +0000
Message-ID: <149376.rc764220589@nixpkgs.nixlore.dev>
In-Reply-To: <149376.patch.bd18b7894382@nixpkgs.nixlore.dev>
References: <149376@nixpkgs.nixlore.dev> <149376.patch.bd18b7894382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149376#discussion_r764220589
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdownify/default.nix b/pkgs/development/python-modules/markdownify/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "python-markdownify";
> +    rev = version;
> +    sha256 = "rvYqcGZqOvWa0SqDUtG49oZ9tR+TK7wcmBWeTCZh7dU=";
> +  };
> +
> +  propagatedBuildInputs = [ beautifulsoup4 six ];
> +
> +  nativeBuildInputs =  [ flake8 ];

looks like it doesn't like the flake version
```
> distutils.errors.DistutilsError: Command '['/nix/store/dgmp76d54xxb3bka1fph17yz7n8rfkai-python3-3.8.12/bin/python3.8', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpf10gjdi7', '--quiet', 'flake8<4,>=3.8']' returned non-zero exit status 1.
```
