From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-5217 (libvpx heap buffer overflow) tracking
Date: Thu, 05 Oct 2023 07:24:45 +0000
Message-ID: <258048.c1748240216@nixpkgs.nixlore.dev>
In-Reply-To: <258048@nixpkgs.nixlore.dev>
References: <258048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258048#issuecomment-1748240216
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell (and I have asked for clarification in the security room - but not yet received an answer), libaom does not vendor libvpx.

It is however a google media codec, and has inherited big parts of libvpx. I've tried finding similar code as what's been patched, but haven't found anything

EDIT: [confirmed as false positive](https://matrix.to/#/!NBBFPbiuttRgTqbrcY:nixos.org/$u_xI5tF1De-X2gHz1zdnR6KZP3j0lMli59EVtfTWvLo?via=nixos.org&via=matrix.org&via=nixos.dev)
