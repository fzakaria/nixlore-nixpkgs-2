From: "kclejeune" <kclejeune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 91.0.4472.101 -> 92.0.4515.43 and aarch64-darwin support
Date: Tue, 09 Nov 2021 23:47:09 +0000
Message-ID: <128979.c964646625@nixpkgs.nixlore.dev>
In-Reply-To: <128979@nixpkgs.nixlore.dev>
References: <128979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128979#issuecomment-964646625
X-GitHub-Login: kclejeune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-darwin support sounds good to me but there are two additional requirements here:
> 
>     1. The `chromedriver` version must be compatible with the stable Chrom{e,ium} release: https://chromedriver.chromium.org/downloads/version-selection (I guess we could consider extending the Nix expressions to support the beta channel as well if required).
> 
>     2. `upstream-info.json` must be generated automatically via `pkgs/applications/networking/browsers/chromium/update.py`

Besides resolving the conflicts, is this all that's needed to get this merged?
