From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix: support yarn v2 and yarn v3
Date: Tue, 21 Jun 2022 01:09:03 +0000
Message-ID: <177762.c1161023670@nixpkgs.nixlore.dev>
In-Reply-To: <177762@nixpkgs.nixlore.dev>
References: <177762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177762#issuecomment-1161023670
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah `yarn2nix` only supports v1 and while I was initially frustrated by this, suffice to say that support for later versions is not recommended.

Yarn v2 and v3 is highly non-deterministic and is largely incompatible with Nix's approach to builds.
