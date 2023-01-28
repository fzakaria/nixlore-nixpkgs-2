From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-rust-crate: handle ILP32 platforms correctly
Date: Sat, 28 Jan 2023 05:07:04 +0000
Message-ID: <212303.c1407295020@nixpkgs.nixlore.dev>
In-Reply-To: <212303@nixpkgs.nixlore.dev>
References: <212303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212303#issuecomment-1407295020
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no experience here, but maybe this change should be in https://github.com/NixOS/nixpkgs/blob/master/lib/systems/parse.nix thinking

In the long run I would like to eliminate `platform.cpu.bits` and replace it with `platform.cpu.bits.pointer` and `platform.cpu.bits.arithmetic`, to force users to think about which one they mean.

But that is a mammoth undertaking.  And it is going to cost me a lot of karma.
