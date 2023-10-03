From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP: All SSL/TLS BINDs fail in nixos-unstable
Date: Tue, 03 Oct 2023 17:48:13 +0000
Message-ID: <258833.c1745447206@nixpkgs.nixlore.dev>
In-Reply-To: <258833@nixpkgs.nixlore.dev>
References: <258833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258833#issuecomment-1745447206
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of the devil. Bisect gave the issue to be in 8a86b98f0ba1c405358f1b71ff8b5e1d317f5db2. Parent commit bc571a7386d20d50f6a6a71c66598695237afacb works without issue.
