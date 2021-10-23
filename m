From: "BentonEdmondson" <BentonEdmondson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram: move the wrapped binary to `$out/libexec` instead of leaving it in place (usually `$out/bin`)
Date: Sat, 23 Oct 2021 23:35:50 +0000
Message-ID: <142674.c950232192@nixpkgs.nixlore.dev>
In-Reply-To: <142674@nixpkgs.nixlore.dev>
References: <142674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142674#issuecomment-950232192
X-GitHub-Login: BentonEdmondson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes that's a great idea. I don't know if it uses `wrapProgram` but I know Python wrappers have to overwrite `argv[0]` to fix it so what you're saying could resolve that.
