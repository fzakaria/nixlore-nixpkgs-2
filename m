From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix build for no_std targets
Date: Sat, 10 Sep 2022 17:03:31 +0000
Message-ID: <190697.c1242768184@nixpkgs.nixlore.dev>
In-Reply-To: <190697@nixpkgs.nixlore.dev>
References: <190697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190697#issuecomment-1242768184
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably also applies to [all the no-std targets](https://github.com/rust-lang/rust/blob/2e44c17c12cec45b6a682b1e53a04ac5b5fcc9d2/src/bootstrap/config.rs#L415-L421) such as uefi, though honestly rust should probably be patched to not build docs by default for these targets.
