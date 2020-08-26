From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Wed, 26 Aug 2020 17:09:42 +0000
Message-ID: <96315.rc477456966@nixpkgs.nixlore.dev>
In-Reply-To: <96315.patch.6ff03ffccf9f@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev> <96315.patch.6ff03ffccf9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#discussion_r477456966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufonormalizer/default.nix b/pkgs/development/python-modules/ufonormalizer/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0nv80x7l7sya5wzyfk9ss93r6bjzjljpkw4k8gibxp1rqrzkdms4";
> +    extension = "zip";
> +  };
> +
> +  doCheck = true;
> +

```suggestion
```
