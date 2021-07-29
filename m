From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix cross compilation and enable documentation
Date: Thu, 29 Jul 2021 11:52:30 +0000
Message-ID: <131826.c889053035@nixpkgs.nixlore.dev>
In-Reply-To: <131826@nixpkgs.nixlore.dev>
References: <131826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131826#issuecomment-889053035
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, AFAIK the only issues with the Makefile are when compiling on darwin (and libscas not being installed properly which breaks `knightos-z80e`. I'll paste some logs.
