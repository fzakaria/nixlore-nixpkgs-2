From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Wed, 26 Aug 2020 17:09:00 +0000
Message-ID: <96315.rc477456506@nixpkgs.nixlore.dev>
In-Reply-To: <96315.patch.6273d3888820@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev> <96315.patch.6273d3888820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#discussion_r477456506
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-randomly/default.nix b/pkgs/development/python-modules/pytest-randomly/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0s9cx692cdchfrjqx7fgf9wnm3fdac211a4hjq1cx9qqnbpdpl2z";
> +  };
> +
> +  propagatedBuildInputs = [ numpy factory_boy faker ];
> +
> +  doCheck = true;

```suggestion
```
