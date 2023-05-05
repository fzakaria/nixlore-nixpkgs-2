From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openhmd: unbreak
Date: Fri, 05 May 2023 22:14:43 +0000
Message-ID: <230216.c1536843960@nixpkgs.nixlore.dev>
In-Reply-To: <230216@nixpkgs.nixlore.dev>
References: <230216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230216#issuecomment-1536843960
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to build fine on x86_64-linux and aarch64-linux, I'm not sure why it was marked as broken.

Maybe it's broken at runtime?  When you're not sure why a package is marked broken, the best thing to do is git blame and see if that explains it, and if not, check out the commit that marked it broken, and try to figure out why it was marked broken, and then check that that no longer applies.
