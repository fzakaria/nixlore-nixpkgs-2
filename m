From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.janeStreet: 0.14 -> 0.15
Date: Sat, 16 Jul 2022 12:30:57 +0000
Message-ID: <166033.c1186172889@nixpkgs.nixlore.dev>
In-Reply-To: <166033@nixpkgs.nixlore.dev>
References: <166033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166033#issuecomment-1186172889
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compared to x86_64 and to hydra's aarch64-darwin job (which does not contain all of ocamlPackage), the only regression is jackline https://hydra.nixos.org/eval/1771667?filter=jackline&compare=1771622&full=
