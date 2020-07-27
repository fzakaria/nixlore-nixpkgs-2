From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pwntools + unicorn update
Date: Mon, 27 Jul 2020 10:52:59 +0000
Message-ID: <93927.c664317524@nixpkgs.nixlore.dev>
In-Reply-To: <93927@nixpkgs.nixlore.dev>
References: <93927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93927#issuecomment-664317524
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it looks like the tests tries to use `gobjcopy` when on macOS. I can't figure out if `objcopy` is already in scope on macOS, or if the `binutils` in nixpkgs prefixes stuff with 'g' since that is apparently customary. In any case, it should be enough to add a wrapper for it. Or we could disable tests on macOS.
