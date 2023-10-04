From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php.buildComposerProject: warn about outdated vendorHash
Date: Wed, 04 Oct 2023 12:27:33 +0000
Message-ID: <258985.c1746775452@nixpkgs.nixlore.dev>
In-Reply-To: <258985@nixpkgs.nixlore.dev>
References: <258985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258985#issuecomment-1746775452
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review says:

6 packages failed to build:
pdepend php81Packages.psysh php82Packages.php-parallel-lint php82Packages.psysh php83Packages.php-parallel-lint php83Packages.psysh

19 packages built:
adminer bookstack php81Packages.box php81Packages.castor php81Packages.composer php81Packages.php-parallel-lint php82Packages.box php82Packages.castor php82Packages.composer php83Packages.box php83Packages.castor php83Packages.composer phpactor phpdocumentor pixelfed platformsh robo snipe-it vimPlugins.phpactor


psysh, pdepend seem to be because of missing lockfiles.

Can you take care of that or ping the appropriate maintainers?
