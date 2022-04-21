From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmXX-ce: fix in darwin by ensuring `$lib/lib` always exist
Date: Thu, 21 Apr 2022 08:58:02 +0000
Message-ID: <169556.c1104906992@nixpkgs.nixlore.dev>
In-Reply-To: <169556@nixpkgs.nixlore.dev>
References: <169556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169556#issuecomment-1104906992
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I build `babashka` locally in macOS, and also the CI successfully build `babashka` and `clojure-lsp` for all platforms.
> 
> Now for the reason I missed this in the #169353: I completely forgot to ask ofborg to build some GraalVM packages (I almost always do, just forgot on that particular PR). Since I only ran the builds locally in Linux, I didn't detect this issue. Completely my bad 😓.

Thank you for fixing it quickly!
