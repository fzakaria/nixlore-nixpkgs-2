From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Mon, 19 Sep 2022 16:03:13 +0000
Message-ID: <162137.c1251223904@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1251223904
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an m1, what can I do?

This passes on my m1 max: `nix build github:nixos/nixpkgs/140d213578ca03815beeb1525b53cd25eab7e883#legacyPackages.x86_64-darwin.rustc` (latest master)
