From: "twoolie" <twoolie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please backport this virtualbox fix to 20.09
Date: Wed, 07 Apr 2021 12:51:48 +0000
Message-ID: <118727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118727
X-GitHub-Login: twoolie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Project name
`nix search` name: nixos.linuxPackages_latest_hardened.virtualbox > virtualbox-modules-6.1.18-5.11.10

This fix [4499318](https://github.com/NixOS/nixpkgs/commit/44993187127edd1e0a20dbe03bcf5bea22943d74) is needed on nixos-20.09 or virtualbox-modules will fail to build against 5.11 kernel.

Please can someone cherry-pick this fix.

###### Notify maintainers

maintainers: @andresilva @svanderburg 

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118727
