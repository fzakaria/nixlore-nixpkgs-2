From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Sat, 08 Jul 2023 18:50:14 +0000
Message-ID: <241339.c1627464958@nixpkgs.nixlore.dev>
In-Reply-To: <241339@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#issuecomment-1627464958
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I am aware, that's just a limitation of `mkYarnPackage` when `import-from-derivation` is disabled :(

Yeah, unfortunately yarn2nix stuff requires that. We will hopefully have better yarn tooling soon (`buildYarnPackage` is next or so on our list), but for now it's either not use yarn2nix or vendor package.json iirc. I'm not at a computer to double check if there's a workaround
