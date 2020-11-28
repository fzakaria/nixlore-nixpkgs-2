From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QMPlay2: init at 20.07.04
Date: Sat, 28 Nov 2020 01:54:32 +0000
Message-ID: <105189.rc531820903@nixpkgs.nixlore.dev>
In-Reply-To: <105189.patch.a843501673f3@nixpkgs.nixlore.dev>
References: <105189@nixpkgs.nixlore.dev> <105189.patch.a843501673f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105189#discussion_r531820903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/qmplay2/default.nix b/pkgs/applications/video/qmplay2/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    qtbase
> +    qttools
> +    taglib
> +  ];
> +
> +  postInstall = ''
> +    # Because we think it is better to use only lowercase letters!
> +    (cd $out/bin; ln -s QMPlay2 qmplay2)

```suggestion
    # Because we think it is better to use only lowercase letters!
    ln -s $out/bin/QMPlay2 $out/bin/qmplay2
```
