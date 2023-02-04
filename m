From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eventual near-hangs with transparent hugepages
Date: Sat, 04 Feb 2023 15:34:10 +0000
Message-ID: <211548.c1416783158@nixpkgs.nixlore.dev>
In-Reply-To: <211548@nixpkgs.nixlore.dev>
References: <211548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211548#issuecomment-1416783158
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other people reported this problem on mailing lists (https://lore.kernel.org/kvm/b8017e09-f336-3035-8344-c549086c2340@kernel.org/). Somebody wrote there that things fixed by dropping caches are a different bug. I'm going to test stuff again when 6.1.9 hits unstable (currently running with transparent hugepages turned off, since their benefit is quite small and completely negated by this bug).
