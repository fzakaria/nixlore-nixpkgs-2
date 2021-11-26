From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toggldesktop missing qt platform plugin xcb
Date: Fri, 26 Nov 2021 16:39:21 +0000
Message-ID: <97659.c980118796@nixpkgs.nixlore.dev>
In-Reply-To: <97659@nixpkgs.nixlore.dev>
References: <97659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97659#issuecomment-980118796
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they use cmake instead of qmake so it should be easy to get it working again since the expression no longer needs to be so complicated https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=toggldesktop
