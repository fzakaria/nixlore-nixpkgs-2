From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Tue, 29 Aug 2023 14:40:27 +0000
Message-ID: <241692.c1697580297@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1697580297
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if it's expected to cause breakages that aren't trivial to resolve (and I think it is), it will be better to stabilize this separately from `staging*`.  For simplicity of comparisons I recommend to base on a commit that's in relatively good shape, e.g. a recent one from https://hydra.nixos.org/jobset/nixpkgs/trunk

Then I can create a jobset, probably for starters just one `*-darwin` of your choice + `x86_64-linux`.
