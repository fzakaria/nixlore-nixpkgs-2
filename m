From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS snapshot dir not accessible in non-root `neededForBoot` mounts
Date: Thu, 03 Oct 2024 03:44:04 +0000
Message-ID: <257505.c2390455544@nixpkgs.nixlore.dev>
In-Reply-To: <257505@nixpkgs.nixlore.dev>
References: <257505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257505#issuecomment-2390455544
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~For what it’s worth, this *seems* to not be a problem with `boot.initrd.systemd.enable = true` (I haven’t A/B tested it yet, but I recently changed and no longer have that problem—or a lot of other issues tbh.)~~
