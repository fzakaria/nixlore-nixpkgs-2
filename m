From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pgadmin 6.11
Date: Fri, 15 Jul 2022 16:21:23 +0000
Message-ID: <179994.c1185698506@nixpkgs.nixlore.dev>
In-Reply-To: <179994@nixpkgs.nixlore.dev>
References: <179994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179994#issuecomment-1185698506
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm holding it wrong but the test fails to evaluate:
```
[nix-shell:~/.cache/nixpkgs-review/pr-179994]$ nix-build nixpkgs/nixos/tests/pgadmin4.nix
error: value is a list while a set was expected

       at /home/symphorien/.cache/nixpkgs-review/pr-179994/nixpkgs/nixos/tests/pgadmin4.nix:49:15:

           48|               # test suite package requirements
           49|               pythonPackages.testscenarios
             |               ^
           50|               pythonPackages.selenium
(use '--show-trace' to show detailed location information)
```
