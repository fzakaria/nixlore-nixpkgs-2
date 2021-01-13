From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use conditionals for all architecture dependent initrd modules
Date: Wed, 13 Jan 2021 15:57:01 +0000
Message-ID: <109280.c759541890@nixpkgs.nixlore.dev>
In-Reply-To: <109280@nixpkgs.nixlore.dev>
References: <109280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109280#issuecomment-759541890
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth since you have a custom kernel setup, would it help if the list in `nixos/modules/profiles/all-hardware.nix` could be separately switched off?
