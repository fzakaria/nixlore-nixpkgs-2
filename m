From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: add cran mirrors
Date: Tue, 28 Mar 2023 00:26:35 +0000
Message-ID: <222993.c1486038478@nixpkgs.nixlore.dev>
In-Reply-To: <222993@nixpkgs.nixlore.dev>
References: <222993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222993#issuecomment-1486038478
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you rather there be a posit entry in mirrors.nix instead? Posit releases it's own packages directly to CRAN, so there isn't really a separate posit-only mirror. Posit is just archiving those snapshots of CRAN, and, if MRAN was still active or another mirror appeared, we could add it to the same section. My understanding (which could be wrong), is fetchurl will simply traverse the list of mirrors until it finds the desired package.

Btw, posit also does bioconductor snapshots
