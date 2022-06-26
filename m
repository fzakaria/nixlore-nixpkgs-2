From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: Work around broken pyopenssl on aarch64-darwin
Date: Sun, 26 Jun 2022 11:59:59 +0000
Message-ID: <179181.r1019413968@nixpkgs.nixlore.dev>
In-Reply-To: <179181@nixpkgs.nixlore.dev>
References: <179181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179181#pullrequestreview-1019413968
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMO this workaround should live in the pyopenssl or sphinx derivation itself, I don't see why this fix should be private to the GHC derivation (and only the 9.0.2 one at that).
