From: "the-mikedavis" <the-mikedavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: 0.6.0 -> 22.03
Date: Mon, 04 Apr 2022 13:54:23 +0000
Message-ID: <167160.c1087586638@nixpkgs.nixlore.dev>
In-Reply-To: <167160@nixpkgs.nixlore.dev>
References: <167160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167160#issuecomment-1087586638
X-GitHub-Login: the-mikedavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also now publish a tarball that contains the source code with the grammar repositories pre-fetched into `runtime/grammars/sources/` (https://github.com/helix-editor/helix/releases/tag/22.03 `helix-22.03-source.tar.xz`). I think you should be able to build helix from this tarball without `HELIX_DISABLE_AUTO_GRAMMAR_BUILD` set - when all the grammars are checked out at the desired revision, there shouldn't be any network requests.
