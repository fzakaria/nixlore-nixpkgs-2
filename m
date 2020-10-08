From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Thu, 08 Oct 2020 13:45:51 +0000
Message-ID: <99956.c705579176@nixpkgs.nixlore.dev>
In-Reply-To: <99956@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#issuecomment-705579176
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > According to qutebrowser latest release notes, qt5.15 is supported. I'm confused now - #97586 tried to make it use qt5.15, why won't it use 5.15 now?
> 
> Indeed, see #97586. However.....see also [3fafb02](https://github.com/NixOS/nixpkgs/commit/3fafb021256bc594cecd949b3edc5bc480fc721f). So the sloppiness wasn't mine here ;)

Note that the upstream author strongly recommends using Qt 5.15 for qutebrowser (because of the obvious security issues when using old browser engines): https://github.com/NixOS/nixpkgs/pull/99456#issuecomment-703523943
