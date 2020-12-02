From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Improve musl support
Date: Wed, 02 Dec 2020 16:16:19 +0000
Message-ID: <105383.c737334929@nixpkgs.nixlore.dev>
In-Reply-To: <105383@nixpkgs.nixlore.dev>
References: <105383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105383#issuecomment-737334929
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried building pkgsStatic.rustc to test the host platform part, but it looks like LLVM would need some fixes first

To be clear (not trying to imply you disagree) I still like doing these fixes even if they are of no practical benefit because:

1. If/when the dependencies are fixed, stuff should just work
2. People very often base new packages off existing packages, so I want existing package's source code to be the best model of how things are done it can be.
