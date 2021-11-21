From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move systemd-lib.nix and systemd-unit-options.nix into utils
Date: Sun, 21 Nov 2021 04:16:46 +0000
Message-ID: <146815.c974752891@nixpkgs.nixlore.dev>
In-Reply-To: <146815@nixpkgs.nixlore.dev>
References: <146815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146815#issuecomment-974752891
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's not too much trouble I'd recommend using inherit instead of with 
https://nix.dev/anti-patterns/language#with-attrset-expression
