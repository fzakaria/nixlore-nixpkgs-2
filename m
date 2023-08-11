From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: fix hash
Date: Fri, 11 Aug 2023 21:47:22 +0000
Message-ID: <248491.r1574406055@nixpkgs.nixlore.dev>
In-Reply-To: <248491@nixpkgs.nixlore.dev>
References: <248491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248491#pullrequestreview-1574406055
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#247725 seems to have introduced a wrong hash.

Also, ofborg didn't build the package(s).
Neither on this PR nor #247725.

Please use the commit message prefix `citra-nightly,citra-canary:` instead of `citra:` in the future. That way, ofborg knows what to build.
E.g. `citra-nightly,citra-canary: fix compat-list hash`

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
