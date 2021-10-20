From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgbrd-grabber: 7.5.1 -> 7.6.2
Date: Wed, 20 Oct 2021 20:22:00 +0000
Message-ID: <142372.c948007397@nixpkgs.nixlore.dev>
In-Reply-To: <142372@nixpkgs.nixlore.dev>
References: <142372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142372#issuecomment-948007397
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to be segfaulting on NixOS, WSL2 NixOS (Trundle), and Nix via Ubuntu for me thinking

Is it a segfault in `libQt5Gui` from inside the `nixpkgs-review`-spawned shell? I also got one, but in my case the `result/` it produced worked from inside a usual user shell, so I assumed it was a `nixpkgs-review` bug.
