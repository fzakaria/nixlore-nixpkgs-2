From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: disable incremental build
Date: Thu, 25 Mar 2021 15:54:27 +0000
Message-ID: <117277.c806991837@nixpkgs.nixlore.dev>
In-Reply-To: <117277@nixpkgs.nixlore.dev>
References: <117277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117277#issuecomment-806991837
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got rid of the codegen-units stuff, as there is no clear consensus... A fix for this would be probably the introduction of another argument to `buildRustCrate`, e.g. `aggressiveOptimizations`, which could enable LTO and lower codegen-units...
