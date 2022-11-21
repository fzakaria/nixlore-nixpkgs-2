From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcxx: link correct libcxxabi version
Date: Mon, 21 Nov 2022 10:51:56 +0000
Message-ID: <201268.c1321863936@nixpkgs.nixlore.dev>
In-Reply-To: <201268@nixpkgs.nixlore.dev>
References: <201268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201268#issuecomment-1321863936
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilding all of `*-darwin` takes several days (if Hydra didn't do anything else).  And it's not just about doing the rebuilds... because after that one can often find some regressions.  Either way, it would significantly interfere with the release process, so it's more of a question for @mweinelt than myself.  (And I haven't really looked at what this PR does.)

There might be other motivation to do full `*-darwin` rebuild anyway, with similar choices of doing it now or a bit later: PR #202126
