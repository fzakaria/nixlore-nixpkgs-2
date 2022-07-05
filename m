From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] syncthing: 1.20.1 -> 1.20.2
Date: Tue, 05 Jul 2022 13:00:21 +0000
Message-ID: <180211.c1175032464@nixpkgs.nixlore.dev>
In-Reply-To: <180211@nixpkgs.nixlore.dev>
References: <180211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180211#issuecomment-1175032464
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds and nixos tests pass (`nix-build -A nixosTests.syncthing -A nixosTests.syncthing-init -A nixosTests.syncthing-relay`).
