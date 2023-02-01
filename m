From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/11: apply upstream fix 103910 so openjdk builds
Date: Wed, 01 Feb 2023 07:50:15 +0000
Message-ID: <212363.r1278576574@nixpkgs.nixlore.dev>
In-Reply-To: <212363@nixpkgs.nixlore.dev>
References: <212363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212363#pullrequestreview-1278576574
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`fetchurl` won't have a stable hash in this case.  This web generates the patch dynamically - there's even git version in the output.  I'd most likely just add the file into nixpkgs git just as others.  (`fetchpatch` is problematic during stdenv bootstrapping)
