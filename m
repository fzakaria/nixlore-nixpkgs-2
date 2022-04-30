From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gcc: if isPower64, add --with-long-double-64 --without-long-double-128
Date: Sat, 30 Apr 2022 10:34:43 +0000
Message-ID: <170857.c1113965265@nixpkgs.nixlore.dev>
In-Reply-To: <170857@nixpkgs.nixlore.dev>
References: <170857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170857#issuecomment-1113965265
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware of such efforts.  I wouldn't expect issues from some parts being built by a bit older compiler.  There are many cycles that are hard to avoid among stdenv parts, e.g. also `glibc`.
