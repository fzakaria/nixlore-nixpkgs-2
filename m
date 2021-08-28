From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install jdk in nixos/nix docker, selector 'jdk*' matches not derivations
Date: Sat, 28 Aug 2021 11:05:44 +0000
Message-ID: <133786.c907610689@nixpkgs.nixlore.dev>
In-Reply-To: <133786@nixpkgs.nixlore.dev>
References: <133786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133786#issuecomment-907610689
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was sure I tested this approach earlier as well, nevertheless it works now:

```bash
nix-env -iA nixpkgs.jdk8
```
