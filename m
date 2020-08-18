From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.django-widget-tweaks: init at 1.4.8
Date: Tue, 18 Aug 2020 08:03:39 +0000
Message-ID: <95737.c675325911@nixpkgs.nixlore.dev>
In-Reply-To: <95737@nixpkgs.nixlore.dev>
References: <95737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95737#issuecomment-675325911
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fails with unrelated error, I think:

```
error: while evaluating 'callPackageWith' at /home/maxxk/.cache/nixpkgs-review/rev-04386a6a506d6cf4da597f82c794b7ee037bb4c9-dirty/nixpkgs/lib/customisation.nix:117:35, called from /home/maxxk/.cache/nixpkgs-review/rev-04386a6a506d6cf4da597f82c794b7ee037bb4c9-dirty/nixpkgs/pkgs/top-level/all-packages.nix:17893:18:
while evaluating 'makeOverridable' at /home/maxxk/.cache/nixpkgs-review/rev-04386a6a506d6cf4da597f82c794b7ee037bb4c9-dirty/nixpkgs/lib/customisation.nix:67:24, called from /home/maxxk/.cache/nixpkgs-review/rev-04386a6a506d6cf4da597f82c794b7ee037bb4c9-dirty/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /home/maxxk/.cache/nixpkgs-review/rev-04386a6a506d6cf4da597f82c794b7ee037bb4c9-dirty/nixpkgs/pkgs/development/tools/gocode-gomod/default.nix:1:1, called from /home/maxxk/.cache/nixpkgs-review/rev-04386a6a506d6cf4da597f82c794b7ee037bb4c9-dirty/nixpkgs/lib/customisation.nix:69:16:
anonymous function at /home/maxxk/.cache/nixpkgs-review/rev-04386a6a506d6cf4da597f82c794b7ee037bb4c9-dirty/nixpkgs/pkgs/development/go-modules/generic/default.nix:3:1 called without required argument 'vendorSha256', at /home/maxxk/.cache/nixpkgs-review/rev-04386a6a506d6cf4da597f82c794b7ee037bb4c9-dirty/nixpkgs/pkgs/development/tools/gocode-gomod/default.nix:3:1
```
