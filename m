From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: fix cross-compilation
Date: Thu, 21 Jul 2022 23:41:45 +0000
Message-ID: <182133.r1047240435@nixpkgs.nixlore.dev>
In-Reply-To: <182133@nixpkgs.nixlore.dev>
References: <182133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182133#pullrequestreview-1047240435
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I recommend adding `strictDeps = true` as this will make sure the native build fails in the current state.
