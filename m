From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: Fix update.pl script for MPS and update
Date: Fri, 30 Jul 2021 14:18:10 +0000
Message-ID: <132043.c889924544@nixpkgs.nixlore.dev>
In-Reply-To: <132043@nixpkgs.nixlore.dev>
References: <132043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132043#issuecomment-889924544
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICS, these packages are x86_64-linux only. They also provide dmg packages for MacOS, but I don't know how we could deal with them.
> 
> Should we constrain the build to x86_64-linux here?

Specifically, the build for jetbrains.idea-community.x86_64-darwin was last successful on 2020-03-14 08:14:10, which was for idea-community 2019.3.3 (https://hydra.nixos.org/build/148157165)
