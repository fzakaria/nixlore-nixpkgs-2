From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: update powernv kernel config
Date: Tue, 28 Sep 2021 09:25:48 +0000
Message-ID: <139284.c929016670@nixpkgs.nixlore.dev>
In-Reply-To: <139284@nixpkgs.nixlore.dev>
References: <139284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139284#issuecomment-929016670
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built `pkgsCross.powernv.linux` from x86_64-linux, and the resulting kernel already had SATA_HOST=y and 9P_FS=m.  Are you sure those are required?
