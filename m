From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.3.0 -> 0.4.1
Date: Tue, 10 Oct 2023 06:33:53 +0000
Message-ID: <257430.c1754491966@nixpkgs.nixlore.dev>
In-Reply-To: <257430@nixpkgs.nixlore.dev>
References: <257430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257430#issuecomment-1754491966
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done it for you, Please remember the advice for your future PRs because other reviewers will say the same.

Also fixed a deprecation warning during the desktop file build, and added a forgotten `inherit meta` so the package's maintainers get tagged for review.
