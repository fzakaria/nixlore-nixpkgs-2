From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `clojure-lsp` issue with `fish` shell
Date: Tue, 11 May 2021 13:03:42 +0000
Message-ID: <122557.c838436540@nixpkgs.nixlore.dev>
In-Reply-To: <122557@nixpkgs.nixlore.dev>
References: <122557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122557#issuecomment-838436540
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yogsototh You are probably using the stable channel 20.09 channel, that should explain why you're still using the `clojure-lsp` with JVM instead of GraalVM compiled binary.

Switch to the unstable channel instead. I am not sure if it will work though since this package was never tested with macOS (and the fact that this package is broken in Hydra: https://hydra.nixos.org/build/142849128).
