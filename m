From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_0_hardened: Add to all-packages.nix
Date: Mon, 12 Dec 2022 16:08:35 +0000
Message-ID: <205642.c1346802006@nixpkgs.nixlore.dev>
In-Reply-To: <205642@nixpkgs.nixlore.dev>
References: <205642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205642#issuecomment-1346802006
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're supposed to just reference the `linuxKernel` attribute now, I don't think we should be adding all the releases to `all-packages` anymore.

IOW: Just use `linuxKernel.packages.linux_6_0_hardened` directly.
