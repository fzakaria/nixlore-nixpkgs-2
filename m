From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krunner: add upstream patch for deprecated virtual method
Date: Sat, 18 Jul 2020 18:03:11 +0000
Message-ID: <93195.c660519093@nixpkgs.nixlore.dev>
In-Reply-To: <93195@nixpkgs.nixlore.dev>
References: <93195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93195#issuecomment-660519093
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the usual practice today is to copy&paste some hash and do a random change in it – and run Nix. As noted on the thread, that's not ideal due to not verifying TLS certs.

Or `lib.fakeSha256` when you do not have a hash handy.
