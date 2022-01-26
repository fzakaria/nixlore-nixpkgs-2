From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid regular expression breaks kresd NixOS module
Date: Wed, 26 Jan 2022 15:41:48 +0000
Message-ID: <156861.c1022323207@nixpkgs.nixlore.dev>
In-Reply-To: <156861@nixpkgs.nixlore.dev>
References: <156861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156861#issuecomment-1022323207
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the obnoxious thing that Nix takes the regexp engine from the C++ library, but the standard does not define such details, so different ~people~ platforms get different things.  On my NixOS the regexp is accepted.
