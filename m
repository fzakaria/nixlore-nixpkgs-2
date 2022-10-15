From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libical: 3.0.14 -> 3.0.15
Date: Sat, 15 Oct 2022 20:44:27 +0000
Message-ID: <194981.c1279829073@nixpkgs.nixlore.dev>
In-Reply-To: <194981@nixpkgs.nixlore.dev>
References: <194981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194981#issuecomment-1279829073
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time debugging `libical-3.0.15` and I think it's a regression from `3.0.14`. Next `libical` release will fix it, but it has a bunch of fixes (all are related to 64-bit `time_t` on 32-bit systems). Rolling things back to `3.0.14` (at least for 32-bit targets) are probably the easiest.
