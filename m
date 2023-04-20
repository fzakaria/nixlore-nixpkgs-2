From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flix: init at 0.35.0
Date: Thu, 20 Apr 2023 01:18:03 +0000
Message-ID: <227034.r1393074599@nixpkgs.nixlore.dev>
In-Reply-To: <227034@nixpkgs.nixlore.dev>
References: <227034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227034#pullrequestreview-1393074599
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
1 package built:
flix

$ /nix/store/hbr5j4sd0rrdlh9hybzsiglvnf2j80la-nix-2.13.3/bin/nix-shell /home/fabian/.cache/nixpkgs-review/pr-227034/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-227034]$ flix
No `flix.toml'. Will load source files from `*.flix`, `src/**`, and `test/**`.
     __   _   _
    / _| | | (_)            Welcome to Flix 0.35.0
   | |_  | |  _  __  __
   |  _| | | | | \ \/ /     Enter an expression to have it evaluated.
   | |   | | | |  >  <      Type ':help' for more information.
   |_|   |_| |_| /_/\_\     Type ':quit' or press 'ctrl + d' to exit.
      
flix> 10 + 1

11    
```
LGTM

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
