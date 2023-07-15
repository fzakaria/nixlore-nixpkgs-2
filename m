From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: use system jemalloc
Date: Sat, 15 Jul 2023 05:59:46 +0000
Message-ID: <243398.r1531292737@nixpkgs.nixlore.dev>
In-Reply-To: <243398@nixpkgs.nixlore.dev>
References: <243398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243398#pullrequestreview-1531292737
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Would you mind adding an entry to the Release Notes?
IIRC Redis uses a custom jemalloc for active defragmentation, which is experimental and disabled by default; but some people might rely on it.

Reviewed-by: marsam <marsam@users.noreply.github.com>
