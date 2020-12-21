From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: fix wrapper tests and building for darwin on staging-next
Date: Mon, 21 Dec 2020 20:30:19 +0000
Message-ID: <107336.c749181875@nixpkgs.nixlore.dev>
In-Reply-To: <107336@nixpkgs.nixlore.dev>
References: <107336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107336#issuecomment-749181875
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would change `setDynamicLinker=1` to `NIX_SET_DYNAMIC_LINKER=${NIX_SET_DYNAMIC_LINKER:-1}`.

@Ericson2314 That's just the test, the stdenv is still broken.
