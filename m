From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.4.0 -> 0.5.2
Date: Thu, 03 Dec 2020 13:43:01 +0000
Message-ID: <103472.c738001738@nixpkgs.nixlore.dev>
In-Reply-To: <103472@nixpkgs.nixlore.dev>
References: <103472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103472#issuecomment-738001738
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using nixpkgs-review, I can build it but I get a error with no config when I try to run it.
```
[nix-shell:~/.cache/nixpkgs-review/pr-103472]$ aerc 
Failed to load config: Unable to load default styleset: Can't find styleset "default" in any of [@SHAREDIR@/stylesets/]
```
Result of `nixpkgs-review pr 103472` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- aerc
