From: "djahandarie" <djahandarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx5-mozc: add support for mozc UT
Date: Fri, 22 Oct 2021 17:12:48 +0000
Message-ID: <142250.c949818509@nixpkgs.nixlore.dev>
In-Reply-To: <142250@nixpkgs.nixlore.dev>
References: <142250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142250#issuecomment-949818509
X-GitHub-Login: djahandarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vonfry I think that pkgbuild file is misleading. arch just has decided to have to separate packages, but there is no technical reason for it.

UT is just an extra dictionary file, which can be added to the existing nix derivation (and in fact the existing derivation already imports some external dictionaries so it'd just be a matter of adding this one).
