From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idrisPackages.data: remove broken package at 2018-03-19
Date: Sat, 08 May 2021 17:01:10 +0000
Message-ID: <122181.r655007271@nixpkgs.nixlore.dev>
In-Reply-To: <122181@nixpkgs.nixlore.dev>
References: <122181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122181#pullrequestreview-655007271
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please also remove the refernce to this file pkgs/development/idris-modules/data.nix': No such file or directory

```
pkgs/development/idris-modules/default.nix
78:    data = callPackage ./data.nix {};
```
