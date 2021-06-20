From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: add useful patch for nixos manual transformation to CommonMark
Date: Sun, 20 Jun 2021 23:36:39 +0000
Message-ID: <127391.c864628514@nixpkgs.nixlore.dev>
In-Reply-To: <127391@nixpkgs.nixlore.dev>
References: <127391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127391#issuecomment-864628514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be nice to have `pandocForManual` derivation tracking latest pandoc version plus unmerged patches.

But first, we will need to come up with a way to package pandoc and its dependencies that is easy to bump while not adding extra load on Haskell team like https://github.com/jtojnar/nixpkgs/tree/pandoc-2.14 would.
