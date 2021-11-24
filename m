From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xorgserver: apply upstream patch
Date: Wed, 24 Nov 2021 08:38:18 +0000
Message-ID: <147238.c977651617@nixpkgs.nixlore.dev>
In-Reply-To: <147238@nixpkgs.nixlore.dev>
References: <147238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147238#issuecomment-977651617
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks some other drivers using the identifier; I'm rebuilding now to find out which.  Maybe they'll all be unused practically, but renaming the identifier shouldn't be hard to patch.
