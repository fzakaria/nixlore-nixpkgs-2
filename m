From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.61.0 -> 1.62.0
Date: Thu, 21 Jul 2022 17:07:38 +0000
Message-ID: <179782.c1191734384@nixpkgs.nixlore.dev>
In-Reply-To: <179782@nixpkgs.nixlore.dev>
References: <179782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179782#issuecomment-1191734384
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, let me start by pinging `.meta.maintainers` to have a look.  The update and breakage are already contained in nixpkgs master and corresponding three channels.
- [ ] `cargo-deb`: @Br1ght0ne
  https://hydra.nixos.org/build/184384351
- [x] `git-branchless`: @msfjarvis, @nh2, @hmenke
  https://hydra.nixos.org/build/184336197
- [x] `rbspy`: @viraptor
  https://hydra.nixos.org/build/184359889
- [ ] `ruffle`: @GovanifY
  https://hydra.nixos.org/build/184381193
- [ ] `rustracer`: @jagajaga
  https://hydra.nixos.org/build/184362392
- [x] `sequoia`: @minijackson, @doronbehar
  https://hydra.nixos.org/build/184407473 - fixed in #182168 .
  
EDIT: added Hydra links.
