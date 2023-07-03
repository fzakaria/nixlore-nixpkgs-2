From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add perl to supported providers
Date: Mon, 03 Jul 2023 08:21:19 +0000
Message-ID: <240082.c1617606369@nixpkgs.nixlore.dev>
In-Reply-To: <240082@nixpkgs.nixlore.dev>
References: <240082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240082#issuecomment-1617606369
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has been known for some time https://github.com/NixOS/nixpkgs/issues/132368 but I dont think anyone is using perl with neovim else this would have been fixed. What I could do instead is:
- always disable perl
- display a warning if user sets withPerl to true that the value is ignored 

?
