From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.seaborn: 0.11.0 -> 0.11.1
Date: Wed, 23 Dec 2020 04:33:11 +0000
Message-ID: <107370.c749926071@nixpkgs.nixlore.dev>
In-Reply-To: <107370@nixpkgs.nixlore.dev>
References: <107370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107370#issuecomment-749926071
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS (`nix-shell -p 'python37.withPackages(ps: with ps; [ seaborn ])' -I https://github.com/r-ryantm/nixpkgs/archive/ebd786e682212feb1c1bbfab80b23778bb6af608.tar.gz` and then made a few plots from an interactive python shell).

No issues. Looks good to me.
