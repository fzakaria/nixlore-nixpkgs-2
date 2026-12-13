From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upki: 1.0.4 -> 1.0.5
Date: Sun, 13 Dec 2026 14:11:27 +0000
Message-ID: <601715.r6320292865@nixpkgs.nixlore.dev>
In-Reply-To: <601715@nixpkgs.nixlore.dev>
References: <601715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601715#pullrequestreview-6320292865
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! You beat me to it :-)

> @cpu the CacheDirectory=upki/revocation has to be changed to CacheDirectory=upki now that the service writes to/var/cache/upki/intermediates -- you should change that upstream too.

Good catch, thank you. See https://github.com/rustls/upki/pull/333

Reviewed-by: cpu <cpu@users.noreply.github.com>
