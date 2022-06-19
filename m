From: "akdor1154" <akdor1154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to rebuild on Raspberry PI4 b+, caused by `bootloader` related options, after recently upgraded
Date: Sun, 19 Jun 2022 13:06:26 +0000
Message-ID: <173948.c1159721686@nixpkgs.nixlore.dev>
In-Reply-To: <173948@nixpkgs.nixlore.dev>
References: <173948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173948#issuecomment-1159721686
X-GitHub-Login: akdor1154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe related.. the sd-image-aarch64 sd seems to force `boot.loader.generic-extlinux-compatible.enable = true;`. Can't figure out how to force it off - mkForce gives a later failure.
