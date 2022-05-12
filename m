From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salt: 3004.1 - bugfixes
Date: Thu, 12 May 2022 16:26:28 +0000
Message-ID: <172129.c1125194160@nixpkgs.nixlore.dev>
In-Reply-To: <172129@nixpkgs.nixlore.dev>
References: <172129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172129#issuecomment-1125194160
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi now as you said it I actually remember doing that too at first and the patch did not apply cleanly. I thought I was using `fetchpatch` wrong.

I think saltstack needs someone to create a fork and maintain a stable branch with just pure fixes. I'm not the only one frustrated by it: https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=259279#c5

I probably would already do it if my use case wasn't very limited and unlikely to show most bugs (right now I only use it in masterless minion mode).
