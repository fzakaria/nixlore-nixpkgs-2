From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: use shared libslirp instead of vendored
Date: Sat, 24 Oct 2020 23:54:56 +0000
Message-ID: <101608.c716070481@nixpkgs.nixlore.dev>
In-Reply-To: <101608@nixpkgs.nixlore.dev>
References: <101608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101608#issuecomment-716070481
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add the reasoning you hinted at in the PR description also to the commit that adds the feature to QEMU? It would be nice to be able to judge why this was done just from the commit logs without yet another indirection.

The reason would likely be 

> So we don't need to patch the vendored libslirp.

Not sure why you left that out.
