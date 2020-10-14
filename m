From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Wed, 14 Oct 2020 04:39:38 +0000
Message-ID: <95542.c708151764@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-708151764
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't given any review of this because I have no experience with embedded Rust. My use case for Rust cross-compilation is to target aarch32 NixOS machines. This looks fine to me, but I'm not very familiar with this area.

It does seem like future work could build off this to always build the sysroot as a separate derivation, allowing the same rustc to be used for native and cross-compiled builds.
