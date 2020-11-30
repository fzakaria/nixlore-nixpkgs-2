From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 30 Nov 2020 15:31:24 +0000
Message-ID: <105439.c735858154@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-735858154
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 That seems to be the same error you got here: https://github.com/NixOS/nixpkgs/pull/102230#issuecomment-733606007 for libretro.gambatte

Are you sure your mac is still working properly? (just asking since this error seems to be really rare, and you hit it twice already -- without anyone else seeing it... :question: )

---

Seems like libmodplug broke in eval [1628634](https://hydra.nixos.org/eval/1628634?filter=libmodplug&compare=1628631&full=#tabs-now-fail), when the changes for big sur where merged: #98541 ([changes](https://hydra.nixos.org/api/scmdiff?uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev2=4dc0a9a0a7f17a08e8a45195a02ebe24b0d91161&branch=&rev1=65c4e2500f25076a2db330b8953410faab817420&type=git))

Could this be a reason for those linker errors?
