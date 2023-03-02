From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: console.font reset to default font at end of boot
Date: Thu, 02 Mar 2023 22:21:11 +0000
Message-ID: <219239.c1452636059@nixpkgs.nixlore.dev>
In-Reply-To: <219239@nixpkgs.nixlore.dev>
References: <219239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219239#issuecomment-1452636059
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see you have videos now. Yeah I think you don't have i915 in the initrd and vconsole setting from udev can race driver load (since driver load resets the fbcon without rerunning the udev rule)

Are you using the https://github.com/NixOS/nixos-hardware module for your framework laptop?
