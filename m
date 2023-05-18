From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: buck2
Date: Thu, 18 May 2023 19:34:13 +0000
Message-ID: <226677.c1553548552@nixpkgs.nixlore.dev>
In-Reply-To: <226677@nixpkgs.nixlore.dev>
References: <226677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226677#issuecomment-1553548552
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:** adding packaging to the upstream flake may be the best idea for now.

Either nixpkgs will need to support Rust-based packages with nightly toolchains (unlikely and for good reasons!) or `buck2` will need to be buildable, and intentionally so, not as a hack, with stable Rust (linked issue: https://github.com/facebook/buck2/issues/265). The good news is that caching solutions exist and @thoughtpolice's work in [buck2-nix](https://github.com/thoughtpolice/buck2-nix) should provide a good bluepoint for where to start with an upstream contribution.

_Full Context: https://github.com/NixOS/nixpkgs/pull/232471#issuecomment-1553481540_

Fortunately, `reindeer` likely will not have the same issue being included in nixpkgs, so I am authoring a PR to add reindeer (issue: https://github.com/NixOS/nixpkgs/issues/232693).
