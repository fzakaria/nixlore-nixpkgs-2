From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dduper: init at v0.04
Date: Sun, 16 May 2021 08:42:51 +0000
Message-ID: <123089.c841787472@nixpkgs.nixlore.dev>
In-Reply-To: <123089@nixpkgs.nixlore.dev>
References: <123089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123089#issuecomment-841787472
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-prefetch-url is not correct for patches. fetchpatch does some normalisation which changes the hash. Please use TOFU: change the hash to all 0, run nix, and get the right hash from the error message.
