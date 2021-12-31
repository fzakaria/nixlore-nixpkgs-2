From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update Raspberry Pi packages
Date: Fri, 31 Dec 2021 03:37:15 +0000
Message-ID: <144649.c1003256131@nixpkgs.nixlore.dev>
In-Reply-To: <144649@nixpkgs.nixlore.dev>
References: <144649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144649#issuecomment-1003256131
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boots on my Pi Zero 2 with the following [extra commits](https://github.com/zhaofengli/nixpkgs/commits/pi02):

- [raspberrypifw: 1.20211029 -> 1.20211118](https://github.com/zhaofengli/nixpkgs/commit/15d3873e8e409e7b919258059a7ddfa01c98e25e)
- [linux_rpi: 1.20211029 -> stable_20211118](https://github.com/zhaofengli/nixpkgs/commit/ec9d0e4c2e1377e0f79886916131b2d38453d93b)
- [ubootRaspberryPi3_{32,64}bit: Add patch to load correct DT for Pi Zero 2 (W)](https://github.com/zhaofengli/nixpkgs/commit/91ac58ccd95b732345c5d9b2b251e0cd8ac53960)
- [sd-image-aarch64.nix: Add config for Pi Zero 2 (W)](https://github.com/zhaofengli/nixpkgs/commit/fa9443d40364b6e9236d64f69f736e736db30ef3)
- The workaround in #126755

Could you cherry-pick?
