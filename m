From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Update Haskell package set to Stackage Nightly 2021-03-17 (plus other fixes)
Date: Wed, 17 Mar 2021 22:18:20 +0000
Message-ID: <116096.c801478713@nixpkgs.nixlore.dev>
In-Reply-To: <116096@nixpkgs.nixlore.dev>
References: <116096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116096#issuecomment-801478713
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume with the newly added aarch64 support, we now need to track down all the packages which _shouldn't_ be supported on aarch64 (such as the macOS-specific 'barbly' which tripped ofborg up), and add them to `unsupported-platforms` in `configuration-hackage2nix.yaml`.
