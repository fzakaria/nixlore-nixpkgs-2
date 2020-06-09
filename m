From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust `wasm32-unknown-unknown` backend
Date: Tue, 09 Jun 2020 08:29:53 +0000
Message-ID: <89426.c641122574@nixpkgs.nixlore.dev>
In-Reply-To: <89426@nixpkgs.nixlore.dev>
References: <89426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89426#issuecomment-641122574
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know our current rustc derivation doesn't support compiling the buildroot for a different target (unless you recompile the whole compiler, possibly)

That is definitely something that I think should be fixed
