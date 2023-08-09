From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails if /mnt is not empty
Date: Wed, 09 Aug 2023 15:21:59 +0000
Message-ID: <244643.c1671617127@nixpkgs.nixlore.dev>
In-Reply-To: <244643@nixpkgs.nixlore.dev>
References: <244643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244643#issuecomment-1671617127
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see #241356. The changes made in #246746 now simply hide that issue. Not sure if that was intended, since now, if the `rmdir` problem exists, but `/mnt` is empty, it won't be removed as intended.
