From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vault-ssh-helper: init at 0.2.1, nixosTests.vault-ssh-helper: init
Date: Thu, 28 Sep 2023 09:33:43 +0000
Message-ID: <252973.rc1339823068@nixpkgs.nixlore.dev>
In-Reply-To: <252973.patch.9d6b538bfd37@nixpkgs.nixlore.dev>
References: <252973@nixpkgs.nixlore.dev> <252973.patch.9d6b538bfd37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252973#discussion_r1339823068
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Please consider the new name-based package directories with auto-imports instead of the old `all-packages.nix`.
See [`pkgs/by-name/README.md`](https://github.com/NixOS/nixpkgs/blob/b6bc4fd51df10517c733c1ffe819ff591924b667/pkgs/by-name/README.md)
