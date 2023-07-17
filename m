From: "bradzacher" <bradzacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NodeJS + Linux - IPC via webpack thread-loader is incorrectly received
Date: Mon, 17 Jul 2023 01:52:38 +0000
Message-ID: <243374.c1637276990@nixpkgs.nixlore.dev>
In-Reply-To: <243374@nixpkgs.nixlore.dev>
References: <243374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243374#issuecomment-1637276990
X-GitHub-Login: bradzacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried Node v20.3.1 (libuv 1.45.0) from nvm and it worked fine.
I tried Node v20.3.1 (libuv 1.45.0) from nix and it crashed.

I also tried 87478fdfdff0980ab8d14bc28940463c60abd436 (node v20.4.0 w/ libuv 1.46.0) and it crashed.
I also tried Node v20.4.0 from nvm (which comes with libuv 1.46.0) and it worked fine.

So I'm back to it being a nix build issue rather than a libuv problem.
