From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make versionned llvm packages discoverable
Date: Fri, 26 Mar 2021 12:24:57 +0000
Message-ID: <115288.c808175632@nixpkgs.nixlore.dev>
In-Reply-To: <115288@nixpkgs.nixlore.dev>
References: <115288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115288#issuecomment-808175632
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* 👍 on recursing into the `llvmPackages_*` sets
* I'd personally prefer phasing out `clangStdenv`, but the current situation is not ideal in terms of discoverability, agreed. Maybe we should move `clangStdenv` to `aliases.nix` and possibly also add versioned `clangStdenv` aliases there?
