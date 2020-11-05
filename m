From: "j0xaf" <j0xaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk+: refactor name
Date: Thu, 05 Nov 2020 07:56:38 +0000
Message-ID: <100947.c722209042@nixpkgs.nixlore.dev>
In-Reply-To: <100947@nixpkgs.nixlore.dev>
References: <100947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100947#issuecomment-722209042
X-GitHub-Login: j0xaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is not working for me since this was merged. I get

```shell
error: attribute 'passthru' at /nix/store/wi4k17dgd5yj7gg6lb0smc9pflgfm5zi-nixpkgs-21.03pre250093.0da76dab4c2/nixpkgs/pkgs/development/libraries/gtk/2.x.nix:80:3 already defined at /nix/store/wi4k17dgd5yj7gg6lb0smc9pflgfm5zi-nixpkgs-21.03pre250093.0da76dab4c2/nixpkgs/pkgs/development/libraries/gtk/2.x.nix:23:3
```
