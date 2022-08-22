From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiconvReal: 1.16 -> 1.17
Date: Mon, 22 Aug 2022 15:07:06 +0000
Message-ID: <184276.c1222491126@nixpkgs.nixlore.dev>
In-Reply-To: <184276@nixpkgs.nixlore.dev>
References: <184276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184276#issuecomment-1222491126
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to test this properly. The output looks strange
```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/184276

1 package built:
tests.pkgs-lib

$ nix-shell /home/onny/.cache/nixpkgs-review/pr-184276/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-184276]$ ./results/tests.pkgs-lib/formats/^C

[nix-shell:~/.cache/nixpkgs-review/pr-184276]$ fd . results/tests.pkgs-lib
results/tests.pkgs-lib/formats
results/tests.pkgs-lib/java-properties-jdk11
results/tests.pkgs-lib/java-properties-jdk17
results/tests.pkgs-lib/java-properties-jdk8
```
