From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.translatepy: 2.2 -> 2.3
Date: Tue, 05 Apr 2022 21:07:17 +0000
Message-ID: <167158.rc843262395@nixpkgs.nixlore.dev>
In-Reply-To: <167158.patch.34829cd77c0e@nixpkgs.nixlore.dev>
References: <167158@nixpkgs.nixlore.dev> <167158.patch.34829cd77c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167158#discussion_r843262395
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/safeio/default.nix b/pkgs/development/python-modules/safeio/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    # Adds setup.py and support files. Will be included in the next release
> +    (fetchpatch {
> +      url = "https://github.com/Animenosekai/safeIO/commit/36169fd16e316feb3d3f23c52881d3cadb331241.patch";
> +      sha256 = "0pk61dv3h79cld0xaial57q56ccl294xcikqwnkr3cqg1646jk4r";
> +    })
> +  ];
> +
> +  doCheck = false;

Mentioning why `doCheck` is set to false helps to avoid duplicate work.

```suggestion
  # Module has no tests
  doCheck = false;
```
