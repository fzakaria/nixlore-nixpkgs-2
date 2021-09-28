From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to change configuration of hydra r-updates jobset
Date: Tue, 28 Sep 2021 08:46:12 +0000
Message-ID: <138210.c928985557@nixpkgs.nixlore.dev>
In-Reply-To: <138210@nixpkgs.nixlore.dev>
References: <138210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138210#issuecomment-928985557
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may also be a good idea to move `r-nixpkgs.nix` from `peti/ci` to nixpkgs as, say, `pkgs/top-level/release-r.nix`, so the jobset can be changed with less hassle.
