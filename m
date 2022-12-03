From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsurface: libsForQt514 -> libsForQt5
Date: Sat, 03 Dec 2022 08:59:32 +0000
Message-ID: <204250.c1336117610@nixpkgs.nixlore.dev>
In-Reply-To: <204250@nixpkgs.nixlore.dev>
References: <204250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204250#issuecomment-1336117610
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts unintentional change in 29db827ea5a (PR #202465).
    
The tarball job then got broken by interaction with PR #202661
  https://hydra.nixos.org/build/200505975
