From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxc-container: split logic into a profile and installation image module
Date: Tue, 12 Jul 2022 17:08:31 +0000
Message-ID: <164129.c1182024174@nixpkgs.nixlore.dev>
In-Reply-To: <164129@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129#issuecomment-1182024174
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on this PR I repeatedly stumbled over `nixos/maintainers/scripts/lxd/lxd-image.nix`. I don't really get why its located under `nixos/maintainers`. It seems unintuitive to me that a hydra job would pull any code from `maintainers`. But I don't understand the structure enough to propose a better place for the logic.
