From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: add darwin support
Date: Sat, 15 Jul 2023 14:48:19 +0000
Message-ID: <243510.c1636791508@nixpkgs.nixlore.dev>
In-Reply-To: <243510@nixpkgs.nixlore.dev>
References: <243510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243510#issuecomment-1636791508
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test on x86_64-darwin failed due to [e2fsprogs](https://github.com/NixOS/nixpkgs/pull/243510/checks?check_run_id=15062728449) which is not supported on darwin.

Can anybody give some tips? I will dig the problem, and try to fix it.
