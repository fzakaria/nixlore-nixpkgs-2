From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.43 -> 5.44
Date: Wed, 08 Feb 2023 21:01:33 +0000
Message-ID: <212030.c1423233063@nixpkgs.nixlore.dev>
In-Reply-To: <212030@nixpkgs.nixlore.dev>
References: <212030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212030#issuecomment-1423233063
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strip-nondeterminism fails its tests (due to regressed functionality) since this upgrade.  I've opened an [upstream bug report](https://salsa.debian.org/reproducible-builds/strip-nondeterminism/-/issues/20).
