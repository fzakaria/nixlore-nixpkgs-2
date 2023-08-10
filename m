From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Thu, 10 Aug 2023 16:02:45 +0000
Message-ID: <244532.rc1290361315@nixpkgs.nixlore.dev>
In-Reply-To: <244532.patch.9a4c9773cf3c@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev> <244532.patch.9a4c9773cf3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#discussion_r1290361315
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildPhase = ''
> +    flit build
> +  '';
> +
> +  meta = with lib; {
> +    description = "Quadratic programming solvers in Python with a unified API";
> +    homepage = "https://github.com/qpsolvers/qpsolvers";
> +    license = licenses.lgpl3;

```suggestion
    license = licenses.lgpl3Plus;
```
https://github.com/qpsolvers/qpsolvers/blob/00545e02615a5efbfea4ba4dd3a324e2da77e4e0/qpsolvers/__init__.py#L10-L11
