From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add flashrom to fwupd in order to support StarBook Mk V
Date: Thu, 26 Jan 2023 11:09:37 +0000
Message-ID: <153238.c1404856912@nixpkgs.nixlore.dev>
In-Reply-To: <153238@nixpkgs.nixlore.dev>
References: <153238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153238#issuecomment-1404856912
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar thanks for the pointers! I got it working locally now. I think it would be useful to make a PR to get this in nixpkgs, no? And I'd like to change fwupd also so that we can at least enable flashrom easily with an override, because now it's kind of annoying that the variable controlling whether we build with flashrom support, is not overridable.
