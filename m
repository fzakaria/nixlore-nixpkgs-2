From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppsspp: fixup after https://github.com/NixOS/nixpkgs/pull/213533
Date: Wed, 01 Feb 2023 07:00:01 +0000
Message-ID: <213910.c1411554246@nixpkgs.nixlore.dev>
In-Reply-To: <213910@nixpkgs.nixlore.dev>
References: <213910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213910#issuecomment-1411554246
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env failed:
error: value is a string while a list was expected

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/applications/emulators/ppsspp/default.nix:121:22:

          120|     description = "A HLE Playstation Portable emulator, written in C++ ("
          121|                   ++ (if enableQt then "Qt" else "SDL + headless") ++ ")";
             |                      ^
          122|     license = lib.licenses.gpl2Plus;

       … while evaluating the attribute 'meta.description'
```

Euh !
