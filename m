From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mkdocs:_1.2.1_->_1.2.2_pymdown-extensions:_init?= =?utf-8?q?_at_8.2_mkdocs-materia=E2=80=A6?=
Date: Tue, 21 Sep 2021 16:36:54 +0000
Message-ID: <138807.rc713224829@nixpkgs.nixlore.dev>
In-Reply-To: <138807.patch.8cf340a8e783@nixpkgs.nixlore.dev>
References: <138807@nixpkgs.nixlore.dev> <138807.patch.8cf340a8e783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138807#discussion_r713224829
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymdown-extensions/default.nix b/pkgs/development/python-modules/pymdown-extensions/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +
> +  propagatedBuildInputs = [
> +    markdown
> +  ];
> +
> +  # test fails due to missing deps
> +  doCheck = false;

At first glance it doesn't look like that there are [missing dependencies](https://github.com/facelessuser/pymdown-extensions/blob/main/requirements/test.txt).
