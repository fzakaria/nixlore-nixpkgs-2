From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: use cfg.package in systemPackages to avoid confusion
Date: Thu, 09 Jun 2022 15:45:48 +0000
Message-ID: <177048.r1001590242@nixpkgs.nixlore.dev>
In-Reply-To: <177048@nixpkgs.nixlore.dev>
References: <177048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177048#pullrequestreview-1001590242
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A big :+1: from me. Can you please remove this line as well because it is no longer used and adds confusion:

https://github.com/NixOS/nixpkgs/blob/83f8315e0e754674225269655ea6084e8cb5032b/nixos/modules/system/boot/systemd.nix#L11
