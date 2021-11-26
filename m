From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 3.16.13 -> 3.16.14
Date: Fri, 26 Nov 2021 19:09:31 +0000
Message-ID: <147262.c980315892@nixpkgs.nixlore.dev>
In-Reply-To: <147262@nixpkgs.nixlore.dev>
References: <147262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147262#issuecomment-980315892
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen if you wand to join and help maintain QGIS in nixpkgs, maybe you can create I PR adding yourself in the maintainers list? I’ll happily approve that!  This would have to be in a separate commit from the bump anyway.

On the subject of LTS v.s. non LTS, as NixOS is a non rolling release, I have always found it easier to maintain LTS versions of packages.  Otherwise backport to release branches can be a pain as it can imply backporting dependencies to new versions which can have bigger impacts than just upgrading qgis. This i has be especially true when migrating from QGIS-2 to QGIS-3. And to be fair, at that  time, just having QGIS-2 (LTS) and QGIS-3 (latest) in tree would have be quite a pain. As of now, the dependencies are much closer than what they used to be at that moment, but I kept this habit of only maintaining QGIS-LTS.

Apart from that, and as far as I am aware, there is no strong reason that prevents us from having both a latest and a lts version available.  Hopefully, we fill not see to much situations where the two versions require incompatible dependencies.
