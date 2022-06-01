From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap-tools in libidn2's closure
Date: Wed, 01 Jun 2022 17:50:27 +0000
Message-ID: <175693.c1143952033@nixpkgs.nixlore.dev>
In-Reply-To: <175693@nixpkgs.nixlore.dev>
References: <175693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175693#issuecomment-1143952033
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something happened with libidn2

glibc got dependency on libidn2, instead of their not-very-good bundled code.  That was in 2aea16c4d6.

I propose yet another hack in PR https://github.com/NixOS/nixpkgs/pull/175785
