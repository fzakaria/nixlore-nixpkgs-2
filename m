From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpy: unbreak on python3.9
Date: Mon, 28 Dec 2020 00:09:55 +0000
Message-ID: <107653.c751532381@nixpkgs.nixlore.dev>
In-Reply-To: <107653@nixpkgs.nixlore.dev>
References: <107653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107653#issuecomment-751532381
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few hits on google for `Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'`, but they're completely inscrutable to me. I marked it as broken on Darwin and linked to your crash report. I also pruned the tests and force-pushed.
