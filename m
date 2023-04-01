From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptables: 1.8.8 -> 1.8.9; fix static
Date: Sat, 01 Apr 2023 18:49:21 +0000
Message-ID: <224198.c1493074140@nixpkgs.nixlore.dev>
In-Reply-To: <224198@nixpkgs.nixlore.dev>
References: <224198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224198#issuecomment-1493074140
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run a nixpkgs-review on it (I wanted to see if it checked the static package set though I dont think so which may explain why I didn't catch this) but it fails early on with unrelated.
```
Automatic merge went well; stopped before committing as requested
error: undefined variable 'ldap'

       at /home/teto/.cache/nixpkgs-review/pr-224198/nixpkgs/pkgs/os-specific/linux/freeipa/default.nix:43:5:

           42|     six
           43|     ldap
             |     ^
           44|     dns
(use '--show-trace' to show detailed location information)
```

I've tested the build on staging and it failed, this MR fixed it so approving
