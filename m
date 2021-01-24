From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: 8.0.0 -> 9.0.0
Date: Sun, 24 Jan 2021 11:26:53 +0000
Message-ID: <110663.c766331983@nixpkgs.nixlore.dev>
In-Reply-To: <110663@nixpkgs.nixlore.dev>
References: <110663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110663#issuecomment-766331983
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing to PR #108363. It seems [kak-lsp is already part of nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L5397), just not part of `kakounePlugins`, where I was expecting it to be present. I will submit a new diff to update existing derivation instead. Should I open a new PR, or overwrite this one ?
