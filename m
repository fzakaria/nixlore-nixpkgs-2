From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407)
Date: Sat, 24 Oct 2020 08:20:21 +0000
Message-ID: <101214.c715879647@nixpkgs.nixlore.dev>
In-Reply-To: <101214@nixpkgs.nixlore.dev>
References: <101214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101214#issuecomment-715879647
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really merged yet, for some reason?

I'd suggest merging into the `staging-next` branch instead of master, as aarch64 [is quite loaded on Hydra](https://hydra.nixos.org/queue-summary) and it should save one `haskellPackages` rebuild.
