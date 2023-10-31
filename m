From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: refactor XKB options into a single attrset
Date: Tue, 31 Oct 2023 19:52:07 +0000
Message-ID: <259891.c1787938998@nixpkgs.nixlore.dev>
In-Reply-To: <259891@nixpkgs.nixlore.dev>
References: <259891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259891#issuecomment-1787938998
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @l0b0 was there a reason not to convert `services.xserver.extraLayouts` to `services.xserver.xkb.extraLayouts` ? Looks kind of weird having layout and extraLayouts on different levels, and extraLayout writes an xkb config file.

@katexochen  I was not aware there were even more XKB-related options. Thanks for bringing this up! I only found the `services.xserver.xkb*` and `services.xserver.layout` when looking into this, but clearly I didn't check enough. Would you be willing to do the refactor, and maybe to check for any other options I missed?
