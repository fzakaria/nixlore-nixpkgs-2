From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: 0.1.2 -> unstable-2022-03-07
Date: Sun, 23 Jan 2022 00:24:45 +0000
Message-ID: <153229.c1019383264@nixpkgs.nixlore.dev>
In-Reply-To: <153229@nixpkgs.nixlore.dev>
References: <153229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153229#issuecomment-1019383264
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as on the CI, this currently fails to build for me. It looks like the example in the comment in `src/workset.rs` is interpreted as a test case, so this will have to be disabled.
