From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: fix dylib on darwin
Date: Mon, 25 Jan 2021 18:54:29 +0000
Message-ID: <110740.c767036429@nixpkgs.nixlore.dev>
In-Reply-To: <110740@nixpkgs.nixlore.dev>
References: <110740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110740#issuecomment-767036429
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for fixing this up, I wondered about darwin yesterday, but forgot to test.

Can confirm `nixUnstable` built fine for me on darwin with this and `:doc` in `nix repl` works as expected.
