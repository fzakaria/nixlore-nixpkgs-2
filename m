From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops 1.7: failed build
Date: Fri, 25 Aug 2023 15:16:18 +0000
Message-ID: <241492.c1693526778@nixpkgs.nixlore.dev>
In-Reply-To: <241492@nixpkgs.nixlore.dev>
References: <241492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241492#issuecomment-1693526778
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I believe the build is broken by https://github.com/NixOS/nixpkgs/pull/246963. It lands on master via https://github.com/NixOS/nixpkgs/pull/248496, and I can get python2 to build on [its parent](https://github.com/NixOS/nixpkgs/commit/bceafd3a3ad0494c87922993a271606acabccf3d) but afterward, not anymore.~ Maybe it's time to give up python2 and mark it as broken...

**Update:** the crossed out observations may be wrong; see the discussions in https://github.com/NixOS/nixpkgs/pull/246963. The only thing that is confirmed is that `python2.7-flit-core` builds fine at https://github.com/NixOS/nixpkgs/commit/bceafd3a3ad0494c87922993a271606acabccf3d but not after https://github.com/NixOS/nixpkgs/pull/248496. Sorry for the confusion...
