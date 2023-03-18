From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set PHP_INI_SCAN_DIR only if not set
Date: Sat, 18 Mar 2023 15:13:04 +0000
Message-ID: <221845.rc1141032881@nixpkgs.nixlore.dev>
In-Reply-To: <221845.patch.e81872b9f437@nixpkgs.nixlore.dev>
References: <221845@nixpkgs.nixlore.dev> <221845.patch.e81872b9f437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221845#discussion_r1141032881
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix

Would be nice to have integration tests with projects affected by this in Nixpkgs to make sure it does not break anything. (Probably will need to commit a `composer2nix`-generated code into Nixpkgs.)
