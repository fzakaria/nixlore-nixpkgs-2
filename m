From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.11.2 -> 0.12.0
Date: Mon, 29 Aug 2022 12:24:06 +0000
Message-ID: <188701.c1230214921@nixpkgs.nixlore.dev>
In-Reply-To: <188701@nixpkgs.nixlore.dev>
References: <188701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188701#issuecomment-1230214921
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that clightning now ships with plugins that are built with rust.

Yes, I am aware of this. Let's address this in the subsequent PRs (or you can try to help me if you have same spare cycles and I'll add your commit to this PR).

I tried several approaches using `rustPlatform.buildRustPackage` and `cargoDeps = rustPlatform.fetchCargoTarball { }` but ultimately failed and run out of time I allocated for creating this update PR.
