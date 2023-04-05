From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: default to 23.0.1
Date: Wed, 05 Apr 2023 20:33:59 +0000
Message-ID: <223238.c1498118084@nixpkgs.nixlore.dev>
In-Reply-To: <223238@nixpkgs.nixlore.dev>
References: <223238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223238#issuecomment-1498118084
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until now we've missed that mesa 23 won't build on darwin:
https://hydra.nixos.org/job/nixpkgs/trunk/mesa_23_0_1.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/mesa_23_0_1.aarch64-darwin
