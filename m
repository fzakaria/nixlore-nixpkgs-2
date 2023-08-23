From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing/driver: Copy cross fix from `modules/misc/nixpkgs.nix`
Date: Wed, 23 Aug 2023 16:38:13 +0000
Message-ID: <250318.c1690285322@nixpkgs.nixlore.dev>
In-Reply-To: <250318@nixpkgs.nixlore.dev>
References: <250318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250318#issuecomment-1690285322
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should Nixpkgs always return spliced packages when it's cross? That _seems_ to be where this is headed, that every invocation of Nixpkgs will do this. Seems unnecessary to do this everywhere if we could do it once and for all.

Yes that will have to be investigated further.
Created a issue https://github.com/NixOS/nixpkgs/issues/251005
