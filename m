From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changes to the git package trigger to many rebuilds
Date: Mon, 12 Dec 2022 16:42:22 +0000
Message-ID: <205804.c1346852904@nixpkgs.nixlore.dev>
In-Reply-To: <205804@nixpkgs.nixlore.dev>
References: <205804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205804#issuecomment-1346852904
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was initially added by @madjar in https://github.com/NixOS/nixpkgs/commit/7d67efa3f23f7d5c494c90b79a63756a3917be6e but AFAICT it's not actually used? The fetcher obviously uses it but I don't see why the derivation needs it.

I was able to build `fd`, `ripgrep` and `rav1e` without git in nativeBuildInputs.
