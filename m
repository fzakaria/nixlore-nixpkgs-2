From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdownify: init at 0.10.1
Date: Tue, 07 Dec 2021 20:52:20 +0000
Message-ID: <149376.rc764352983@nixpkgs.nixlore.dev>
In-Reply-To: <149376.rc764220589@nixpkgs.nixlore.dev>
References: <149376@nixpkgs.nixlore.dev> <149376.rc764220589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149376#discussion_r764352983
X-GitHub-Login: milahu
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

oops. note to self: also do a clean build

patch is in https://github.com/matthewwithanm/python-markdownify/pull/57
