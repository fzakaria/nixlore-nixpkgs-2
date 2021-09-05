From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lighthouse: initial lighthouse ethereum service
Date: Sun, 05 Sep 2021 09:48:46 +0000
Message-ID: <128984.c913119715@nixpkgs.nixlore.dev>
In-Reply-To: <128984@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984#issuecomment-913119715
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I update to 1.5.1 which is compatible with Rust 1.53+.

With https://github.com/NixOS/nixpkgs/pull/124157 merged most tests pass now. Only one needs to be disable because it requires internet access.

Does somebody have an idea whyt the ofborg fails? Seems like a problem with a dependency (ganache-cli).
