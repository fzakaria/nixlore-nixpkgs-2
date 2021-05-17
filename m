From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Mon, 17 May 2021 20:43:21 +0000
Message-ID: <105026.c842625318@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-842625318
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I switch native builds from `x86_64-darwin`  to `aarch64-darwin`? 

I am trying the following but it seems it's building x86_64 binaries:

```
nix-shell --argstr system aarch64-darwin -I nixpkgs=/Users/xxx/nixos/nixpkgs -p hello
```
