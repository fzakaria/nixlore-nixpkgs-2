From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.55.0 -> 1.56.0
Date: Mon, 15 Nov 2021 10:30:47 +0000
Message-ID: <142515.c968751051@nixpkgs.nixlore.dev>
In-Reply-To: <142515@nixpkgs.nixlore.dev>
References: <142515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142515#issuecomment-968751051
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msteen: `vaultwarden` refuses to build after rust updates: https://hydra.nixos.org/log/n5m6nxi6z0k3rsak03npslhd1nd105ic-vaultwarden-1.23.0.drv

(and you're in its `meta.maintainers`).  Confusingly it complains that rust version is too old, even though it broke after _increase_ of rust version if I look right.
