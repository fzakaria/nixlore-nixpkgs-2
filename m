From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Thu, 27 Aug 2020 16:51:58 +0000
Message-ID: <96315.rc478560192@nixpkgs.nixlore.dev>
In-Reply-To: <96315.rc478537441@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev> <96315.rc478537441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#discussion_r478560192
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontPens/default.nix b/pkgs/development/python-modules/fontPens/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "1za15dzsnymq6d9x7xdfqwgw4a3003wj75fn2crhyidkfd2s3nd6";
> +    extension = "zip";
> +  };
> +
> +  propagatedBuildInputs = [ fonttools ];
> +
> +  # can't check due to circular dependency with fontParts
> +  doCheck = false;

Added in 21d369c55f5e3952cc372764b0f58b778baac62c.
