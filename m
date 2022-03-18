From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: lua-unbound
Date: Fri, 18 Mar 2022 11:05:40 +0000
Message-ID: <164571.c1072304556@nixpkgs.nixlore.dev>
In-Reply-To: <164571@nixpkgs.nixlore.dev>
References: <164571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164571#issuecomment-1072304556
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your overrides.nix doesn't match what I posted:

```nix
luaunbound = super.luaunbound.override({
    externalDeps = [
      { name = "libunbound"; dep = pkgs.unbound; }
    ];
  });
```
