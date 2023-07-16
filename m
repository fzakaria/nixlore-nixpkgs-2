From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyd: keyboard specific configuration
Date: Sun, 16 Jul 2023 10:55:52 +0000
Message-ID: <241867.c1637052233@nixpkgs.nixlore.dev>
In-Reply-To: <241867@nixpkgs.nixlore.dev>
References: <241867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241867#issuecomment-1637052233
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkordalski this patch is ready. If you are using unstable nixos, you can update the packages with `sudo nix flake lock --update-input nixpkgs` with a flake switch (do you use flakes?). Can you confirm that the multi-file configuration is working now?
