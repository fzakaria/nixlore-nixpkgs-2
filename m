From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build with patched GHC fails
Date: Mon, 03 May 2021 19:34:21 +0000
Message-ID: <121604.c831483795@nixpkgs.nixlore.dev>
In-Reply-To: <121604@nixpkgs.nixlore.dev>
References: <121604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121604#issuecomment-831483795
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was not a nix problem, though the error message is cryptic.
I replicated printf with standard logger function and issue disappeared.
So I conclude there is some tests checking ghc stdout don't outline properly their presence.
