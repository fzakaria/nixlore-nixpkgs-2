From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: publish sbom of rust dependencies
Date: Tue, 14 Feb 2023 20:33:05 +0000
Message-ID: <216355.c1430338675@nixpkgs.nixlore.dev>
In-Reply-To: <216355@nixpkgs.nixlore.dev>
References: <216355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216355#issuecomment-1430338675
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The three formats for SBOMs that I know of are cyclonedx, spdx and swid. There is existing tooling against all three (although I'm a bit more familiar with cyclonedx).
cargo-auditable would make for a fourth format but something rust specific and that would require extra tooling to compose with other SBOMs.
It definitely looks like a similar idea though.
