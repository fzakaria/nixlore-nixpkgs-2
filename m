From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Sat, 30 Jul 2022 11:20:45 +0000
Message-ID: <180732.c1200140100@nixpkgs.nixlore.dev>
In-Reply-To: <180732@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#issuecomment-1200140100
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get
> 
> ```
> /nix/store/irw99629gg7imi0lj0gzb1kjv0zm3ljg-sonic-pi-4.0.3/bin/sonic-pi: /nix/store/irw99629gg7imi0lj0gzb1kjv0zm3ljg-sonic-pi-4.0.3/bin/.sonic-pi-wrapped: /bin/bash: bad interpreter: No such file or directory
> /nix/store/irw99629gg7imi0lj0gzb1kjv0zm3ljg-sonic-pi-4.0.3/bin/sonic-pi: line 68: /nix/store/irw99629gg7imi0lj0gzb1kjv0zm3ljg-sonic-pi-4.0.3/bin/.sonic-pi-wrapped: Success
> ```

Oops I broke that (for systems other than my laptop) when cleaning up the `postPatch` section. Can you try the update I just pushed?
