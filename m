From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Sun, 25 Jun 2023 21:45:23 +0000
Message-ID: <234311.c1606272526@nixpkgs.nixlore.dev>
In-Reply-To: <234311@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#issuecomment-1606272526
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed this PR to introduce a new variant of the kernel, `linux_rust`, which will enable the RUST and SAMPLES_RUST options. Currently there is no actual drivers that use the rust infrastructure, so this is my way to prove that it works. Once we actually want to enable rust support in the distro kernel, we can flip a switch in common-config.nix.

@phip1611 what you are trying to do — using nix-shell to build a rust-enabled kernel outside of nixpkgs — is a valid use case, however I would consider it a different issue than providing a rust-enabled kernel in nixpkgs, and as such out of scope of this PR.
