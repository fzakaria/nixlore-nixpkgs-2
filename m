From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unit: 1.26.1 -> 1.27.0
Date: Fri, 15 Jul 2022 17:08:43 +0000
Message-ID: <176063.c1185737759@nixpkgs.nixlore.dev>
In-Reply-To: <176063@nixpkgs.nixlore.dev>
References: <176063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176063#issuecomment-1185737759
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test does not evaluate for me:
```
[nix-shell:~/.cache/nixpkgs-review/pr-176063]$ nix-build nixpkgs/nixos/tests/web-servers/unit-php.nix 
error: attribute 'usedPhp81' missing

       at /home/symphorien/.cache/nixpkgs-review/pr-176063/nixpkgs/nixos/tests/web-servers/unit-php.nix:21:29:

           20|           index = "info.php";
           21|           options.file = "${pkgs.unit.usedPhp81}/lib/php.ini";
             |                             ^
           22|         };
       Did you mean usedPhp80?
(use '--show-trace' to show detailed location information)

```
