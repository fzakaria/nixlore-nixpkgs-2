From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slimserver: add perlPackages.NetHTTPSNB as a dependency
Date: Thu, 14 Jan 2021 15:11:53 +0000
Message-ID: <109299.r568328686@nixpkgs.nixlore.dev>
In-Reply-To: <109299@nixpkgs.nixlore.dev>
References: <109299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109299#pullrequestreview-568328686
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, thanks for the contribution!

- Tested `perlPackages.NetHTTPSNB` OK on linux x64
- Basic test of the `slimserver` service OK on linux x64 via nixos-shell, plugins appear. (Would be great to have a `nixos/tests/` for it).

Result of `nixpkgs-review pr 109299` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- perl530Packages.NetHTTPSNB
- perl532Packages.NetHTTPSNB
- slimserver

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
