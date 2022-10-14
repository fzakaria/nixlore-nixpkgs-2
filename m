From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gd: enable AVIF support
Date: Fri, 14 Oct 2022 16:07:25 +0000
Message-ID: <158698.c1279196116@nixpkgs.nixlore.dev>
In-Reply-To: <158698@nixpkgs.nixlore.dev>
References: <158698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158698#issuecomment-1279196116
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's some nulls in all-packages.nix
```
gd = callPackage ../development/libraries/gd {
  automake = automake115x;
  libtiff = null;
  libXpm = null;
};
```
