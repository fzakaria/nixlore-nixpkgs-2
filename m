From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: remove andreabedini
Date: Fri, 12 Feb 2021 06:45:44 +0000
Message-ID: <112863.c778011719@nixpkgs.nixlore.dev>
In-Reply-To: <112863@nixpkgs.nixlore.dev>
References: <112863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112863#issuecomment-778011719
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you remove yourself from the packages you maintain as well?
```
pkgs/development/python-modules/aws-sam-translator/default.nix
33:    maintainers = [ lib.maintainers.andreabedini ];

pkgs/development/tools/aws-sam-cli/default.nix
99:    maintainers = with maintainers; [ andreabedini lo1tuma ];
```
