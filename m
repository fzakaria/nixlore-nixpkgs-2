From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add various lsp and formatter packages in Node.js
Date: Tue, 13 Jul 2021 20:57:38 +0000
Message-ID: <129320.c879397372@nixpkgs.nixlore.dev>
In-Reply-To: <129320@nixpkgs.nixlore.dev>
References: <129320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129320#issuecomment-879397372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Is it step 2 that I have made error? I have run the following command and I got this error:
> 
> ```
> ~/Desktop/nixpkgs/pkgs/development/node-packages master
> ❯ sh generate.sh
> error: getting status of '/Users/hugosum/Desktop/nixpkgs/pkgs/development/node-packages/node-env.nix': No such file or directory
> (use '--show-trace' to show detailed location information)
> ```
> 
> [https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md?rgh-link-date=2021-07-13T15%3A15%3A51Z)

You want to run ``(cd pkgs/development/node-packages && ./generate.sh)``.
