From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.05 without linux5.15] Kernels 2021-11-06
Date: Thu, 11 Nov 2021 12:09:33 +0000
Message-ID: <145358.c966251130@nixpkgs.nixlore.dev>
In-Reply-To: <145358@nixpkgs.nixlore.dev>
References: <145358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145358#issuecomment-966251130
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this will break the `linuxPackages_hardened` build without #141681 / [2590f71](https://github.com/NixOS/nixpkgs/commit/2590f714c826c4a8975c3ba3e91acab4988928b3)

https://github.com/NixOS/nixpkgs/blob/cfac20316eabd81fc02f3d3d8bbd31f24c19457d/pkgs/os-specific/linux/kernel/manual-config.nix#L124 looks like a part of that was already in the release
