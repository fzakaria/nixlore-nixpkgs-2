From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Sun, 24 Oct 2021 02:43:51 +0000
Message-ID: <141684.c950250071@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-950250071
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit https://github.com/NixOS/nixpkgs/pull/141684/commits/77e346f6eda9811cbd33ce0ff9fcce6b47364fea appears to be working fine
(some earlier commits had unrelated problems).
Latest commit is definitely not working.
adf4e67 failing
https://github.com/NixOS/nixpkgs/pull/141684/commits/517b471539df74c472bad54eb709028cd7b0e6db failing

From commit 361dd22 I get an icu build failure (and not the cargo build problem).
I should probably try to have a look at that one first.

my best guess though is that this is either related to the glibc update or the curl update.
