From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-cli: init at 0.0.3
Date: Wed, 12 Jul 2023 06:50:33 +0000
Message-ID: <214844.c1631947018@nixpkgs.nixlore.dev>
In-Reply-To: <214844@nixpkgs.nixlore.dev>
References: <214844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214844#issuecomment-1631947018
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Freed-Wu the rime-cli you linked to seems to be different from the one coc-rime depends on

It's my fault. [coc-rime](https://github.com/tonyfettes/coc-rime) use this [rime-cli](https://github.com/tonyfettes/rime-cli). I use it by a flake.nix. In that flake.nix, I name it as rime-cli-server to avoid conflict. Maybe we can provide packages in nixpkgs for coc-rime and rime-cli-server? @tonyfettes, maybe we can rename [rime-cli](https://github.com/tonyfettes/rime-cli) to rime-cli-server to avoid conflict?
