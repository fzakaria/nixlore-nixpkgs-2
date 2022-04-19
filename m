From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: preload autoloads
Date: Tue, 19 Apr 2022 10:26:24 +0000
Message-ID: <168954.c1102478356@nixpkgs.nixlore.dev>
In-Reply-To: <168954@nixpkgs.nixlore.dev>
References: <168954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1102478356
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this can be tested with this line:

```sh
nix-shell -I nixpkgs=$PWD -p "emacsNativeComp.pkgs.withPackages(e:[])" --run "emacs -Q -nw"
```

I also want to build some tests for this wrapper in the future to catch these things.
