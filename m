From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.5 -> 6.7; fix cross compiling
Date: Sat, 05 Sep 2020 12:32:49 +0000
Message-ID: <95910.c687604567@nixpkgs.nixlore.dev>
In-Reply-To: <95910@nixpkgs.nixlore.dev>
References: <95910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95910#issuecomment-687604567
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Proposed revert #97218.

This PR contains two commits, the cross-compile fixes and the version bump, the later of which seems to [introduce this regression](https://git.savannah.gnu.org/cgit/texinfo.git/commit/?id=2cd1cfc788d207cef7da5053be1b2ea76a301149).
I think it should be fairly easy to patch this forward, but if you want to revert, would it make sense to just revert the version bump (I'm mostly interested in the cross-compile fixes anyways).
Since I cannot test against Darwin, I'm afraid I cannot offer much active help in form of testing.
