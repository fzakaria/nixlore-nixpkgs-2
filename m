From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: update
Date: Sun, 05 Jul 2020 16:08:56 +0000
Message-ID: <92043.c653906952@nixpkgs.nixlore.dev>
In-Reply-To: <92043@nixpkgs.nixlore.dev>
References: <92043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92043#issuecomment-653906952
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the only thing that needs the mass rebuild is the 77 -> 78 bump, because it needs the newer nss. Another problem is that esr-68 doesn't seem to compile with the nss 3.54.
