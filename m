From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc12: 12.2.0 -> 12.3.0
Date: Tue, 13 Jun 2023 10:24:48 +0000
Message-ID: <232075.c1589007129@nixpkgs.nixlore.dev>
In-Reply-To: <232075@nixpkgs.nixlore.dev>
References: <232075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232075#issuecomment-1589007129
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, since this merged I find that `gcc` builds using only one core; very slow.

gcc-12.2.0 does not exhibit this problem.

Is anybody else experiencing this?

gcc-12.3.0 refactored the magic backdoor that gcc uses to talk to gnumake's jobserver; I suspect that is the culprit.
