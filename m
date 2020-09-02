From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Wed, 02 Sep 2020 11:31:26 +0000
Message-ID: <96861.c685667181@nixpkgs.nixlore.dev>
In-Reply-To: <96861@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#issuecomment-685667181
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's prolly best to not merge any uses of this mvn2nix tool into nixpkgs yet. The developer intends to showcase and open an RFC about it soon, see https://github.com/fzakaria/mvn2nix/pull/4#issuecomment-676697207.

> My plan is to try and get this in a polished state before NixCon and submit a RFC (Request For Content) to talk about it.

If it ends up being merged, that would automatically solve your import-from-derivation problem.
