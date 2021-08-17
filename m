From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchant: Add nuspell support
Date: Tue, 17 Aug 2021 09:33:04 +0000
Message-ID: <133205.c900143863@nixpkgs.nixlore.dev>
In-Reply-To: <133205@nixpkgs.nixlore.dev>
References: <133205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133205#issuecomment-900143863
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The consequence is that we should no longer need to propagate `aspell` and `hspell`. It would be interesting to find what prunes the libtool files though. Nixpkgs setup hook, libtool itself or enchant’s build system.
