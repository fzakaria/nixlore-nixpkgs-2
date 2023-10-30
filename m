From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: 544 -> 549
Date: Mon, 30 Oct 2023 12:06:35 +0000
Message-ID: <259249.c1785046224@nixpkgs.nixlore.dev>
In-Reply-To: <259249@nixpkgs.nixlore.dev>
References: <259249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259249#issuecomment-1785046224
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the aarch64-linux build is broken due to pillow-heif, [hydrus did build](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.hydrus.aarch64-linux) before that breakage tough. Runs fine and LGTM, waiting for darwin ofborg. EDIT: same on darwin. This is food for ZHF
