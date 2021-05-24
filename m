From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix sandbox-paths option
Date: Mon, 24 May 2021 11:01:57 +0000
Message-ID: <123970.c846964614@nixpkgs.nixlore.dev>
In-Reply-To: <123970@nixpkgs.nixlore.dev>
References: <123970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123970#issuecomment-846964614
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also broke the aarch64 builders for hydra, see e.g. https://logs.nix.ci/?key=nixos/nixpkgs.124246&attempt_id=45480a0c-f9b4-4d70-b139-6bde1947e4eb
