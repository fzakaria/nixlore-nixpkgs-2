From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: Fix some things for cross builds
Date: Mon, 20 Dec 2021 00:14:20 +0000
Message-ID: <138321.c997490689@nixpkgs.nixlore.dev>
In-Reply-To: <138321@nixpkgs.nixlore.dev>
References: <138321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138321#issuecomment-997490689
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm OK thanks for digging into this. That is a very awkward function, especially as I think it uses LLD as a library so it's not all clear if *any* `-C linker` flag would do the right thing. Or can the target JSON set the linker flavor directly?

It might be good to take it up with upstream that their logic here is a quiet complex for distros that are just trying to keep things as uniform as possible while supporting cross compilation.
