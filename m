From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: disable stripping once again on ARMv8
Date: Sat, 19 Sep 2020 09:12:58 +0000
Message-ID: <98265.c695188609@nixpkgs.nixlore.dev>
In-Reply-To: <98265@nixpkgs.nixlore.dev>
References: <98265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98265#issuecomment-695188609
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm confused as to why there's a diff on Darwin and why ofborg seems to be trying to rebuild some x86_64 targets. I was expecting this to only cause rebuilds on ARMv8.

Evaluation also fails on ARMv8 and it seems to be for a completely unrelated reason :(
