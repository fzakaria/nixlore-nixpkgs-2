From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 05 Jun 2023 20:45:51 +0000
Message-ID: <222142.c1577449380@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#issuecomment-1577449380
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'd prefer to see TeX Live 2022 and 2023 distributed together (say `texlive` and `texliveUnstable`) instead of jumping straight to an arbitrary daily snaphot. What do you think?

(This means producing an appropriate `tlpdb-unstable.nix` that contains the differences with `tlpdb.nix`, so as to keep the size of Nixpkgs reasonable.)
