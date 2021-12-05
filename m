From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] haskellPackages: update stackage and hackage
Date: Sun, 05 Dec 2021 00:24:16 +0000
Message-ID: <148359.c986141271@nixpkgs.nixlore.dev>
In-Reply-To: <148359@nixpkgs.nixlore.dev>
References: <148359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148359#issuecomment-986141271
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I revised `dhall-nixpkgs-1.0.7` to lower the bound on `base64-bytestring` so it will work against the default version.  Once the revision is picked up then that should fix the `dhall-nixpkgs` build failure
