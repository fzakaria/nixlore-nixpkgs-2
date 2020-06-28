From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nxpmicro-mfgtools: init at 1.3.191
Date: Sun, 28 Jun 2020 15:39:15 +0000
Message-ID: <91634.c650782428@nixpkgs.nixlore.dev>
In-Reply-To: <91634@nixpkgs.nixlore.dev>
References: <91634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91634#issuecomment-650782428
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on am64
- [x] executables tested on am64
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] phases are respected
- [x] patches that are remotely available are fetched with `fetchpatch`

##### Possible improvements

##### Comments

It's my first "real" review but it looks fine. Thanks for the contribution.

Result of `nixpkgs-review pr 91634` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- nxpmicro-mfgtools
