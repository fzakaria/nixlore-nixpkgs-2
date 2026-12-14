From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badvpn: drop
Date: Mon, 14 Dec 2026 00:42:44 +0000
Message-ID: <601011.c7683826722@nixpkgs.nixlore.dev>
In-Reply-To: <601011@nixpkgs.nixlore.dev>
References: <601011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601011#issuecomment-7683826722
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a Distro, outside the very core packages, we don't have any semblance of a threat model to judge even high-impact cases like Ghostscript. Which makes pattern-matching an illusion of taking things seriously. 

For this package, the documentation suggests the one use case (and no other) which happens to be the only remotely reasonable use case, when SOCKS proxy is provided by SSH (and thus has-to-be-trusted)

Yeah, single-author packages without external audits cannot be trusted to parse maliciious cases of SOCKS protocol, sure (by the way, updates are not even relevant here, it's too fuzzable to rely on vulnerabilities being reported and fixed) — but the only reasonable use case here avoids this problem.
