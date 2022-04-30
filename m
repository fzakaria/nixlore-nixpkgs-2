From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 30 Apr 2022 06:44:22 +0000
Message-ID: <168826.c1113932275@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1113932275
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's much duplicated code in `nixos/modules/tasks/visionfive.nix` and `nixos/modules/installer/sd-card/sd-image-riscv64-visionfive.nix`, and I'm not seeing hardware specific configurations for other hardware in `nixos/module/tasks`,  shall we remove the former altogether.
