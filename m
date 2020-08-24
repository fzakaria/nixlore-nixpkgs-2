From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update friture to master branch, add necessary python packages
Date: Mon, 24 Aug 2020 02:06:36 +0000
Message-ID: <93543.rc475305774@nixpkgs.nixlore.dev>
In-Reply-To: <93543.patch.3f5be829b719@nixpkgs.nixlore.dev>
References: <93543@nixpkgs.nixlore.dev> <93543.patch.3f5be829b719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93543#discussion_r475305774
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopengl-accelerate/default.nix b/pkgs/development/python-modules/pyopengl-accelerate/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "01iggy5jwxv7lxnj51zbmlbhag9wcb7dvrbwgi97i90n0a5m3r8j";
> +  };
> +
> +  meta = {
> +    description = "This set of C (Cython) extensions provides acceleration of common operations for slow points in PyOpenGL 3.x";
> +    homepage = "http://pyopengl.sourceforge.net/";
> +    maintainers = with lib.maintainers; [ laikq ];
> +    license = "BSD-style";

From [the source](https://bazaar.launchpad.net/~mcfletch/pyopengl/trunk/view/head:/license.txt) it looks like this is the [3-Clause BSD license](https://opensource.org/licenses/BSD-3-Clause). So this would be `lib.licenses.bsd3`
