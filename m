From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: Add nix-update-script support
Date: Thu, 22 Jul 2021 11:15:45 +0000
Message-ID: <131006.c884834318@nixpkgs.nixlore.dev>
In-Reply-To: <131006@nixpkgs.nixlore.dev>
References: <131006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131006#issuecomment-884834318
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work if I use the `update.nix` script. I often use:

```sh
nix-shell maintainers/scripts/update.nix --argstr package flameshot
```
or 
```sh
nix-shell maintainers/scripts/update.nix --argstr maintainer otavio
```

So how can I use this workflow without it?
