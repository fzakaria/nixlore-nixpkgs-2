From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: 1.20.9 -> 1.20.10 (CVE-2020-14360 CVE-2020-25712)
Date: Fri, 04 Dec 2020 21:27:56 +0000
Message-ID: <105631.r545307647@nixpkgs.nixlore.dev>
In-Reply-To: <105631@nixpkgs.nixlore.dev>
References: <105631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105631#pullrequestreview-545307647
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried to build the test on the aarch64 community box. It failed at a different derivation (`/nix/store/pks75fwq9yh1pyicnb707nfblmibk3x4-gst-plugins-good-1.18.1.drv`). Then I tried to build it on master (1917e6fd9e793f8279c8e3b5e03b13355bbb3784) and it failed on yet another derivation (`/nix/store/gv7lm6z08s2q8a46nlbj6ddighf7yglr-bolt-0.9.drv`). So either way, looks like this is not a regression.

Thanks @TredwellGit!

Reviewed-by: timokau <timokau@users.noreply.github.com>
