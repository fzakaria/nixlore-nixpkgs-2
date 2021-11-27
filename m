From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: z3: missing Z3Config.cmake
Date: Sat, 27 Nov 2021 17:20:16 +0000
Message-ID: <105358.c980727843@nixpkgs.nixlore.dev>
In-Reply-To: <105358@nixpkgs.nixlore.dev>
References: <105358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105358#issuecomment-980727843
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baltoli Hello, you performed the latest bump to the z3 package. would you be interested in converting it over to using cmake?

for reference you can use the arch pkgbuild https://github.com/archlinux/svntogit-community/blob/packages/z3/trunk/PKGBUILD

it should be simpler than the current recipe due to it using `ninja install`
