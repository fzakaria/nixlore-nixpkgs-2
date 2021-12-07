From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdownify: init at 0.10.1
Date: Tue, 07 Dec 2021 15:59:15 +0000
Message-ID: <149376.rc764138711@nixpkgs.nixlore.dev>
In-Reply-To: <149376.patch.bd18b7894382@nixpkgs.nixlore.dev>
References: <149376@nixpkgs.nixlore.dev> <149376.patch.bd18b7894382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149376#discussion_r764138711
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdownify/default.nix b/pkgs/development/python-modules/markdownify/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "rvYqcGZqOvWa0SqDUtG49oZ9tR+TK7wcmBWeTCZh7dU=";
> +  };
> +
> +  propagatedBuildInputs = [ beautifulsoup4 ];
> +
> +  nativeBuildInputs =  [ flake8 ];
> +
> +  checkInputs = [ pytest ];

Could you please check if `pytestCheckHook` works?

```suggestion
  checkInputs = [ pytestCheckHook ];
```
