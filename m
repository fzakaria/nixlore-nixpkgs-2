From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aarch64: update bootstrap-files
Date: Mon, 20 Dec 2021 09:38:11 +0000
Message-ID: <151399.c997756462@nixpkgs.nixlore.dev>
In-Reply-To: <151399@nixpkgs.nixlore.dev>
References: <151399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151399#issuecomment-997756462
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for aarch64-linux we have native builders on Hydra, so I expect we'd prefer to take the native bootstrap tools.  (I didn't realize this difference when pointing you to risc-v.)  https://hydra.nixos.org/job/nixpkgs/trunk/stdenvBootstrapTools.aarch64-linux.dist probably
