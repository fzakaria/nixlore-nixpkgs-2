From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreaction: init at 4.2.0
Date: Thu, 22 Jul 2021 08:22:14 +0000
Message-ID: <131024.c884737646@nixpkgs.nixlore.dev>
In-Reply-To: <131024@nixpkgs.nixlore.dev>
References: <131024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131024#issuecomment-884737646
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I understood correctly. Add fetchpath and postpatch?
> 
> You can do either
> 
> ```nix
> patches = [(fetchpatch {
>   url = "https://gitlab.com/cubocore/coreapps/coreaction/-/commit/1d1307363614a117978723eaad2332e6e8c05b28.patch";
>   sha256 = "039x19rsm23l9vxd5mnbl6gvc3is0igahf47kv54v6apz2q72l3f";
> })];
> ```
> 
> which fixes the problem + adds another widget, **or** the `postPatch` way, which fixes only the typo without introducing any new features into the 4.2.0 build.

Yes, I did it.
