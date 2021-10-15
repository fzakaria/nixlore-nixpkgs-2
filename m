From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emergency.service is broken & plymouth
Date: Fri, 15 Oct 2021 22:53:30 +0000
Message-ID: <141801.c944792485@nixpkgs.nixlore.dev>
In-Reply-To: <141801@nixpkgs.nixlore.dev>
References: <141801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141801#issuecomment-944792485
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some changes need to be made to `nixos/modules/system/boot/emergency-mode.nix` and the plymouth module so that that path will be to where the plymouth binary is
