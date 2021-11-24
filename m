From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.xf86videovmware is broken
Date: Wed, 24 Nov 2021 07:18:36 +0000
Message-ID: <147199.c977597630@nixpkgs.nixlore.dev>
In-Reply-To: <147199@nixpkgs.nixlore.dev>
References: <147199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147199#issuecomment-977597630
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We didn't update xorgserver or this driver.  It's libdrm update which triggered this, PR #145123.
