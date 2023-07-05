From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lvm: toggle initrd enable option independently of main options
Date: Wed, 05 Jul 2023 09:07:58 +0000
Message-ID: <240600.c1621342382@nixpkgs.nixlore.dev>
In-Reply-To: <240600@nixpkgs.nixlore.dev>
References: <240600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240600#issuecomment-1621342382
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the PR has been updated @ElvishJerricco, thank you!

It would be nice if you could test this now @NotAShelf, since you were the one with LUKS root but no LVMs and `config.services.lvm.enable == false`, but no worries if you don't have time/bandwidth since I'm pretty confident this will work for you
