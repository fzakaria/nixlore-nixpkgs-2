From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootNanoPCT4: Init at 2021.01
Date: Sat, 16 Jan 2021 05:03:49 +0000
Message-ID: <109423.c761419978@nixpkgs.nixlore.dev>
In-Reply-To: <109423@nixpkgs.nixlore.dev>
References: <109423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109423#issuecomment-761419978
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it to build just fine after switching away from the cross-compile version. I installed the image, and it tries to boot, but it gets stuck in a Getty loop (loading the info below repeatedly, see the screenshot).

https://imgur.com/a/Ryrh90t

Re-flashing with the pre-built u-boot images that I took from Armbian u-boot resolves the issue, and I can boot the Nix installer successfully.
