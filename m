From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: pass EFI variable flags during update too
Date: Tue, 17 Jan 2023 00:02:28 +0000
Message-ID: <211151.c1384683301@nixpkgs.nixlore.dev>
In-Reply-To: <211151@nixpkgs.nixlore.dev>
References: <211151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211151#issuecomment-1384683301
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we just need to increase the size of the FS in the test? The kernel is uncompressed on aarch64-linux so it's rather large. I think it plus the initrd must have just recently eclipsed 60M. I can put that in this PR if you like but it did all work fine on my real system.
