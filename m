From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: disable documentation on risc-v
Date: Fri, 04 Aug 2023 17:06:27 +0000
Message-ID: <242019.c1665931206@nixpkgs.nixlore.dev>
In-Reply-To: <242019@nixpkgs.nixlore.dev>
References: <242019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242019#issuecomment-1665931206
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message is misleading, the build is failing due to a segmentation fault, I have collected some information and filed a bug report with rustc (https://github.com/rust-lang/rust/issues/114473)
