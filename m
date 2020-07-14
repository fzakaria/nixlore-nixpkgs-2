From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug in Minio object storage server, devs of Minio suggest to upgrade
Date: Tue, 14 Jul 2020 12:03:59 +0000
Message-ID: <93086.c658141035@nixpkgs.nixlore.dev>
In-Reply-To: <93086@nixpkgs.nixlore.dev>
References: <93086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93086#issuecomment-658141035
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JosephLucas I'd happily help you out in filing a PR against nixpkgs that bumps minio to its latest version.

It should just be a matter of bumping the version number in `pkgs/servers/minio/default.nix`, changing both hashes to zeroes, and then trying to `nix-build -A minio` from the root folder of the checkout.
