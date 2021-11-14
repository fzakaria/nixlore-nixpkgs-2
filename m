From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg: 2.2.27 -> 2.3.3
Date: Sun, 14 Nov 2021 14:46:47 +0000
Message-ID: <145434.c968304432@nixpkgs.nixlore.dev>
In-Reply-To: <145434@nixpkgs.nixlore.dev>
References: <145434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145434#issuecomment-968304432
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a fairly new user of Nix / NixOS, so I'm not familiar with how we make these decisions. FWIW, nixpkgs' gnupg package is the only package on my systems that is on 2.2. As an example, both Arch and Homebrew are on 2.3 - so whenever I use gpg agent forwarding from a nix-packaged gnupg to one of my other hosts I get a warning or even incompatibility issues sometimes. If we don't want to upgrade `gnupg`, I would hope we at least provide this as `gnupg33` (or provide the LTS version as `gnupg32` for folks who don't want to upgrade).
