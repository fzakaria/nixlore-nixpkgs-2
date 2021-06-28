From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: error: symbol grub_calloc not found (after upgrade to 21.05)
Date: Mon, 28 Jun 2021 05:49:53 +0000
Message-ID: <127925.c869376709@nixpkgs.nixlore.dev>
In-Reply-To: <127925@nixpkgs.nixlore.dev>
References: <127925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127925#issuecomment-869376709
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ppenguin We had this on one of our servers, where I think we determined that it was caused by an incompatible (old) version of grub in firmware being unable to load the _newer_ version. Are you sure you don't have an old version being loaded from somewhere? I realize you're not on UEFI, but I imagine it could come from all manner of places if you haven't explicitly reinstalled it.

TL;DR: I'm not (yet) convinced there's an actual problem with this version of grub, except for a backwards incompatibility that's really not advertised in a nice way.
