From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: disable Windows font variants (by default)
Date: Tue, 14 Jul 2020 20:55:13 +0000
Message-ID: <93051.c658408585@nixpkgs.nixlore.dev>
In-Reply-To: <93051@nixpkgs.nixlore.dev>
References: <93051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93051#issuecomment-658408585
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was incorrect. I ran `nix path-info -S` and the closure size is actually halved.
Before: 4113944904 (3.8G)
After: 2057293344 (1.9G)
