From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Mon, 23 May 2022 15:49:11 +0000
Message-ID: <120479.c1134845564@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1134845564
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good to see some progress here.
> 
> A while ago, I asked if the package can be named `manim` instead of `manim-community` as that's how it is on [PyPI](https://pypi.org/projects/manim), [AUR](https://aur.archlinux.org/packages/manim/), [MSYS2](https://packages.msys2.org/base/mingw-w64-manim). See [#120479 (comment)](https://github.com/NixOS/nixpkgs/pull/120479#discussion_r641612354). Can that be relooked?

I think the issue is that `manim` already exists in nixpkgs, see repology: https://repology.org/project/manim/versions. I am in favour of using the same name as other repos do though, not sure what the best solution would be here.
