From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-option: update to nix 2.15
Date: Thu, 13 Jul 2023 21:47:42 +0000
Message-ID: <237442.c1634963164@nixpkgs.nixlore.dev>
In-Reply-To: <237442@nixpkgs.nixlore.dev>
References: <237442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237442#issuecomment-1634963164
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note that this is not being built on hydra for darwin - why is this?

I did a nix flake update and home-manager seems to need this but the compile fails on aarch64-darwin.

I attach the nix log
[log.txt](https://github.com/NixOS/nixpkgs/files/12044700/log.txt)
