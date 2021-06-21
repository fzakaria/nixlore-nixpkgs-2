From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: npm prettier
Date: Mon, 21 Jun 2021 09:11:58 +0000
Message-ID: <126804.c864870967@nixpkgs.nixlore.dev>
In-Reply-To: <126804@nixpkgs.nixlore.dev>
References: <126804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126804#issuecomment-864870967
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the odd really important node package should be aliased but putting `recurseIntoAttrs` on `nodePackages` so it shows up in `nix search` might be best.
Would adding it increase the evaluation time or are there any other negatives?
