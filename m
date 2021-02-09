From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 10:55:32 +0000
Message-ID: <112500.r586418652@nixpkgs.nixlore.dev>
In-Reply-To: <112500@nixpkgs.nixlore.dev>
References: <112500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500#pullrequestreview-586418652
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hook is cargo/rust version dependent, not? Maybe then keep it as a part of `rustPlatform` so we don't mix rust/cargo versions in a build.
