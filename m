From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.cryptsetup: fix build
Date: Thu, 16 Dec 2021 14:10:30 +0000
Message-ID: <148948.r834133510@nixpkgs.nixlore.dev>
In-Reply-To: <148948@nixpkgs.nixlore.dev>
References: <148948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148948#pullrequestreview-834133510
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but I'd rather it was refactored a bit more aggressively.  This is targeting staging, so we don't need to worry about avoiding rebuilds.  I've expanded on what I mean below:
