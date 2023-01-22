From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: reflect changed libdir location for hadrian built GHCs
Date: Sun, 22 Jan 2023 16:41:10 +0000
Message-ID: <212107.c1399539059@nixpkgs.nixlore.dev>
In-Reply-To: <212107@nixpkgs.nixlore.dev>
References: <212107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212107#issuecomment-1399539059
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to investigate the darwin rebuilds still.

Edit: Working as intended, affects `ghcHEAD` – here the bindists used for bootstrapping are using hadrian, so the derivations used for building hadrian change.
