From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: generate.sh
Date: Sat, 13 Feb 2021 22:52:13 +0000
Message-ID: <112846.c778689470@nixpkgs.nixlore.dev>
In-Reply-To: <112846@nixpkgs.nixlore.dev>
References: <112846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112846#issuecomment-778689470
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird, I don't have that folder at all
```
❯ exa /nix/store/pr5lnglmrcbbrdl0d2cbgzaln4rk6293-node_node2nix-1.9.0
"/nix/store/pr5lnglmrcbbrdl0d2cbgzaln4rk6293-node_node2nix-1.9.0": No such file or directory (os error 2)
```
I have node2nix installed on my system
``` 
❯ which node2nix
/run/current-system/sw/bin/node2nix
```

however it doesn't appear in my store
```
❯ nix-env --query --installed
home-manager-path
jq-1.6
```
I'm not sure why that is

I am using home-manager on darwin. I tried installing node2nix on nix-darwin directly, but the error persists.
Not sure what to do next.
