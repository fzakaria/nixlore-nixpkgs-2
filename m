From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_11: 2.11.0 -> 2.11.1
Date: Thu, 01 Dec 2022 08:26:44 +0000
Message-ID: <203818.c1333391103@nixpkgs.nixlore.dev>
In-Reply-To: <203818@nixpkgs.nixlore.dev>
References: <203818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203818#issuecomment-1333391103
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would backport additions to `nixVersions` without bumping the default.  With patch releases (e.g. now) it seems appropriate to imply bumping the default, too.  Perhaps with some lag after getting to `nixos-unstable` channel, if there are no "urgent" fixes.
