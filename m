From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: add optional-dependencies
Date: Thu, 23 Jun 2022 02:33:13 +0000
Message-ID: <175422.c1163856136@nixpkgs.nixlore.dev>
In-Reply-To: <175422@nixpkgs.nixlore.dev>
References: <175422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175422#issuecomment-1163856136
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you mean to add `passthru.optional-dependencies.socks` to `propagatedBuildInputs` instead of `passthru.optional-dependencies.secure`? `pysocks` was a dependency before, but none of the `secure` packages were (for Python 3).
