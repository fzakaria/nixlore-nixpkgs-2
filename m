From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vala:_0.56.7_=E2=86=92_0.56.9?=
Date: Tue, 04 Jul 2023 21:47:01 +0000
Message-ID: <241298.c1620777383@nixpkgs.nixlore.dev>
In-Reply-To: <241298@nixpkgs.nixlore.dev>
References: <241298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241298#issuecomment-1620777383
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds fine to me if it makes it easier to maintain.

If this is too much of a pain, we could just drop the patches and disable `valadoc` completely and only use `vala.override { enableValadoc = true; }`  where it is needed. See the discussion when these patches were introduced https://github.com/NixOS/nixpkgs/pull/53000#issuecomment-451976311

**Edit:** Looks like this is also what openembedded ended up doing https://github.com/openembedded/openembedded-core/commit/dc4555d3cb6109e57c2dcfcc6713f69e1ef99755
