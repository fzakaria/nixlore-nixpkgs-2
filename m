From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: Add auto-update support
Date: Tue, 09 Feb 2021 11:39:06 +0000
Message-ID: <112179.c775876875@nixpkgs.nixlore.dev>
In-Reply-To: <112179@nixpkgs.nixlore.dev>
References: <112179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112179#issuecomment-775876875
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it can @ajs124. 

With this in place, I can run:

```sh
nix-shell maintainers/scripts/update.nix --argstr package anydesk
```
