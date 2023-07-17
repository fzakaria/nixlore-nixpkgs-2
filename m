From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `extra-utils` is not allowed to refer to the following paths `util-linux-2.39-mount`
Date: Mon, 17 Jul 2023 21:56:50 +0000
Message-ID: <243820.c1638941380@nixpkgs.nixlore.dev>
In-Reply-To: <243820@nixpkgs.nixlore.dev>
References: <243820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243820#issuecomment-1638941380
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And that in turn can't trivially be tested end-to-end because nixos-generate-config doesn't actually support non-legacy zfs mounts...

I've written a test and a little prose about the issue: https://github.com/lheckemann/nixpkgs/commit/f8c6c29d82d441d28ece49ddac7a612c03637751
