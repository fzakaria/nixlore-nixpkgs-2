From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCIUtils out of date pci.ids
Date: Sun, 14 Feb 2021 19:33:18 +0000
Message-ID: <112644.c778828767@nixpkgs.nixlore.dev>
In-Reply-To: <112644@nixpkgs.nixlore.dev>
References: <112644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112644#issuecomment-778828767
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, we can't "just" make `hwdata` multi-output, as it's a fixed-output derivation, but we could fake it through multiple derivations.  Maybe just the work-around for simplicity then?
