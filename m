From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: use dontUnpack instead of no-op phase
Date: Fri, 13 Jan 2023 04:54:17 +0000
Message-ID: <196334.c1381314016@nixpkgs.nixlore.dev>
In-Reply-To: <196334@nixpkgs.nixlore.dev>
References: <196334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196334#issuecomment-1381314016
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I remember I did quite a bit of cross testing with this.  Note that the only change to splicing here is _moving away from it_ for `targetPrefix`.
