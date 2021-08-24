From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Tue, 24 Aug 2021 11:21:38 +0000
Message-ID: <128735.c904552249@nixpkgs.nixlore.dev>
In-Reply-To: <128735@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#issuecomment-904552249
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lwgeom` has been reverted, and I have confirmed that the following packages are broken on `nixos-unstable` but fixed in this PR:
- `fftwtools`
- `r_import`
- `R_cache`

@collares has confirmed that the other packages affected by this PR were broken and are now fixed.
