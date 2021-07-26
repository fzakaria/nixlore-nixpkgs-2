From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: 5.13-rc6 -> 5.14-rc3
Date: Mon, 26 Jul 2021 22:13:57 +0000
Message-ID: <131552.c887063302@nixpkgs.nixlore.dev>
In-Reply-To: <131552@nixpkgs.nixlore.dev>
References: <131552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131552#issuecomment-887063302
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should refuse to update hardened to 5.13 unless it is not dependent on linux_latest. It has been discussed many times how the hardened patches make everything less secure because of how long they take to fix known security vulnerabilities in order to provide mitigations for unknown security vulnerabilities.
