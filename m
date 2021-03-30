From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden_rs: remove failing integration test
Date: Tue, 30 Mar 2021 15:37:40 +0000
Message-ID: <118072.c810363810@nixpkgs.nixlore.dev>
In-Reply-To: <118072@nixpkgs.nixlore.dev>
References: <118072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118072#issuecomment-810363810
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Firefox should mostly come from the cache: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.firefox-unwrapped.x86_64-linux/all

Ah, it actually seems like the x86_64 tests are [now passing](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.bitwarden.sqlite.x86_64-linux/all)! 

However, aarch64 is [still failing](https://hydra.nixos.org/eval/1659145?filter=bitwarden&compare=1658896&full=#tabs-still-fail). 

Maybe the problem is that firefox is not cached for aarch64? https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.firefox-unwrapped.aarch64-linux/all
