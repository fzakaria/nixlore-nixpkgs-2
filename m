From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nawk: 20180827 -> unstable-2021-02-15, fix noweb and nawk cross-complation
Date: Mon, 08 Mar 2021 17:26:59 +0000
Message-ID: <114657.c792926263@nixpkgs.nixlore.dev>
In-Reply-To: <114657@nixpkgs.nixlore.dev>
References: <114657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114657#issuecomment-792926263
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's for `passthru.pkgs = [ noweb.tex ]` which is so users can add noweb to their TeX Live stacks, e.g. `texlive.combine { inherit noweb; }`. I'm open to better approaches.
