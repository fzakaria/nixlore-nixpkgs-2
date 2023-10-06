From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: fix tests defined with pkgs.nixosTest
Date: Fri, 06 Oct 2023 12:53:32 +0000
Message-ID: <259318.c1750626899@nixpkgs.nixlore.dev>
In-Reply-To: <259318@nixpkgs.nixlore.dev>
References: <259318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259318#issuecomment-1750626899
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That option does not exist, the `node` part can be called whatever you want.

https://github.com/NixOS/nixpkgs/blob/bcfbc809d6ed05af795415e1cfbdaec6385cca5f/nixos/lib/testing/nodes.nix#L57-L69

```console
error: The option `nodes.machine.node' does not exist. Definition values:
```
