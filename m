From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnd: 0.10.0 -> 0.10.3, enable same features as upstream
Date: Wed, 08 Jul 2020 09:30:23 +0000
Message-ID: <89668.r444571550@nixpkgs.nixlore.dev>
In-Reply-To: <89668@nixpkgs.nixlore.dev>
References: <89668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89668#pullrequestreview-444571550
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Not a golang expert, but looking at lnd's Makefile, it seems that in order to make the tags show up in lncli version I think we have to add a -ldflags=-X github.com/lightningnetwork/lnd/build.RawTags=... build flag (and another one for build.CommitHash to fix lnd -version)

Reviewed-by: jonasnick <jonasnick@users.noreply.github.com>
