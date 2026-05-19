From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: make pkgsMusl a no-op
Date: Tue, 19 May 2026 03:04:59 +0000
Message-ID: <136549.r4315378851@nixpkgs.nixlore.dev>
In-Reply-To: <136549@nixpkgs.nixlore.dev>
References: <136549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136549#pullrequestreview-4315378851
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems entirely reasonable, I had to do something similar for the CUDA package sets (use the already-constructed package set rather than creating a new one to avoid clobbering/blowing away changes).

Reviewed-by: ConnorBaker <ConnorBaker@users.noreply.github.com>
