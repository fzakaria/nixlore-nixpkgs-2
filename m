From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document disabling cargo phases in Rust builds
Date: Tue, 29 Aug 2023 17:55:13 +0000
Message-ID: <247035.c1697892407@nixpkgs.nixlore.dev>
In-Reply-To: <247035@nixpkgs.nixlore.dev>
References: <247035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247035#issuecomment-1697892407
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got the impression that `rustPlatform.buildRustPackage` is doing additional things that are necessary for Rust packages even when they are using Makefiles, like vendoring all the dependencies into a derivation before building the actual derivation.

This can be done by setting `cargoDeps` and using `rustPlatform.cargoSetupHook`, you can search for these words in the repository to find some examples.
