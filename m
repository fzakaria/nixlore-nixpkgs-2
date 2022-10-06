From: "alienzj" <alienzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio quarto support version problem
Date: Thu, 06 Oct 2022 01:57:05 +0000
Message-ID: <194071.c1269206185@nixpkgs.nixlore.dev>
In-Reply-To: <194071@nixpkgs.nixlore.dev>
References: <194071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194071#issuecomment-1269206185
X-GitHub-Login: alienzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why I can't install quarto.

```
❯ nix run home-manager --no-write-lock-file -- switch --flake "./#yoga"
warning: Git tree '/home/alienzj/projects/configuration/dotfiles' is dirty
warning: input 'nur' has an override for a non-existent input 'nixpkgs'
error: undefined variable 'quarto'

       at /nix/store/bxw7lblqams3ld3rc6xmnalwy533hd4k-source/home/modules/development/library/default.nix:89:5:

           88|
           89|     quarto
             |     ^
           90|
(use '--show-trace' to show detailed location information)
```
