From: "alexprivalov" <alexprivalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: 1.0.83 -> 2023.227.93198
Date: Thu, 17 Aug 2023 10:20:08 +0000
Message-ID: <249324.c1682026025@nixpkgs.nixlore.dev>
In-Reply-To: <249324@nixpkgs.nixlore.dev>
References: <249324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249324#issuecomment-1682026025
X-GitHub-Login: alexprivalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Kranzes Hi! Could you please merge PR? Now it is ready. I returned back `unpackCmd = "mkdir root ; dpkg-deb -x $curSrc root";`, 'cause otherwise I wan't able to install program. The same build number in versions(in nix file and output of `twingate version`) will be in next PR - it is implemented, but wasn't included in this release.
> > Thank you in advance.
> 
> Did you change the spec of the version?

yes, you are right - now it has format `Year-Day.BuildNumber`
