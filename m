From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling rustc-1.60.0 fails (build on x86_64, target aarch64, QEMU)
Date: Sat, 30 Jul 2022 13:44:29 +0000
Message-ID: <183956.c1200160463@nixpkgs.nixlore.dev>
In-Reply-To: <183956@nixpkgs.nixlore.dev>
References: <183956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183956#issuecomment-1200160463
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't recall rustc being broken on 22.05. Note that the cross-compilation support in master is generally better than in the release branches.

I'd like to improve that but for now my recommendation is using master (or one of the unstable branches).
