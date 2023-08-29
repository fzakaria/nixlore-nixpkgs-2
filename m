From: "skyfmmf" <skyfmmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document disabling cargo phases in Rust builds
Date: Tue, 29 Aug 2023 21:02:29 +0000
Message-ID: <247035.c1698140414@nixpkgs.nixlore.dev>
In-Reply-To: <247035@nixpkgs.nixlore.dev>
References: <247035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247035#issuecomment-1698140414
X-GitHub-Login: skyfmmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be done by setting `cargoDeps` and using `rustPlatform.cargoSetupHook`

Then maybe this should be documented instead? I have never used that approach and therefore don't feel comfortable documenting it. But it's fine to close this PR if there is a documented way of building rust applications with different build systems.
