From: "zanculmarktum" <zanculmarktum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set console font in 21.05
Date: Thu, 03 Jun 2021 16:24:44 +0000
Message-ID: <125521.c854004115@nixpkgs.nixlore.dev>
In-Reply-To: <125521@nixpkgs.nixlore.dev>
References: <125521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125521#issuecomment-854004115
X-GitHub-Login: zanculmarktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it works with `setfont` from `20.09`, i.e.

```
# $(nix-build --no-out-link -E 'with import (builtins.fetchTarball { name = "source"; url = "https://releases.nixos.org/nixos/20.09/nixos-20.09.4215.85960bea533/nixexprs.tar.xz"; sha256 = "03zx29f7n1m2n6q8jp2lq5nyfm4w92wmrxrif11liw2am01qy6bi"; }) {}; kbd')/bin/setfont ter-112n
```

Very interesting.
