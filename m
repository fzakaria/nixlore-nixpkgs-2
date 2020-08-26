From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Wed, 26 Aug 2020 17:09:50 +0000
Message-ID: <96315.rc477457055@nixpkgs.nixlore.dev>
In-Reply-To: <96315.patch.ca485d929cd5@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev> <96315.patch.ca485d929cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#discussion_r477457055
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicodedata2/default.nix b/pkgs/development/python-modules/unicodedata2/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner  = "mikekap";
> +    repo   = pname;
> +    rev    = version;
> +    sha256 = "0p9brbiwyg98q52y0gfyps52xv57fwqfpq0mn18p1xc1imip3h2b";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  doCheck = true;

```suggestion
  checkInputs = [ pytest ];
```
