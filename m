From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Thu, 20 Aug 2020 03:01:28 +0000
Message-ID: <95542.c676901374@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-676901374
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm having trouble understanding that diff. Are you suggesting that the the target JSON be stored in `stdenv.hostPlatform.rustc`? I'd also like to note that the TOML code is only used for sysroot code (needed for building targets that rustc itself wasn't compiled for). TOML isn't used for the target JSON.

Either way, based on crossing paths with the work you've done with Rust for custom targets, you seem to be much more experienced with this than I.
