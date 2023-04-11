From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluffychat failed to build
Date: Tue, 11 Apr 2023 19:37:01 +0000
Message-ID: <196803.c1503988649@nixpkgs.nixlore.dev>
In-Reply-To: <196803@nixpkgs.nixlore.dev>
References: <196803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196803#issuecomment-1503988649
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't fixed here. Tried installing from master:

```
error: hash mismatch in fixed-output derivation '/nix/store/g85iw0s8vik78rh4mdlz5c66kcsq6kaz-fluffychat-1.2.0-deps-flutter-v2.10.5-x86_64-linux.tar.gz.drv':
         specified: sha256-1PDX023WXRmRe/b1L+6Du91BvGwYNp3YATqYSQdPrRY=
            got:    sha256-+ukpDl74JZgVEgYMoRbNvRxXWFRNBFDp2EEj9tCRev0=
error: 1 dependencies of derivation '/nix/store/fb0pjiy0m4yq05n298fcma381bga8831-fluffychat-1.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h7pf49fl25qrhzbnd4i6z2g9sw3il3r5-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7q2g60k7ysd2yy4z3n76rzv51wwr17b1-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/djxv8964fv61hk6vn53ivmhid1nswch1-nixos-system-nixos-23.05pre472020.db24d86dd8a.drv' failed to build
```

It looks like it's still something having to do with the Flutter dependency.
