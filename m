From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcc: fix Hydra builds for bootstrapTools.mips64el-linux-gnuabin32
Date: Thu, 25 Aug 2022 10:11:27 +0000
Message-ID: <185284.c1227059557@nixpkgs.nixlore.dev>
In-Reply-To: <185284@nixpkgs.nixlore.dev>
References: <185284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185284#issuecomment-1227059557
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yes: https://hydra.nixos.org/eval/1777726?filter=mips
Some failing jobs remain, but those steps probably shouldn't be attempted and "fix" would be by removing them (or something similar).
