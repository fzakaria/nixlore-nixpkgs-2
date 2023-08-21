From: "ilikefrogs101" <ilikefrogs101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unity3D "no usable version of libssl was found"
Date: Mon, 21 Aug 2023 06:49:40 +0000
Message-ID: <250448.c1685749652@nixpkgs.nixlore.dev>
In-Reply-To: <250448@nixpkgs.nixlore.dev>
References: <250448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250448#issuecomment-1685749652
X-GitHub-Login: ilikefrogs101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright so I feel dumb or annoyed  and very confused or something now but It wasn't working when I had it like this
```nix
 (pkgs.unityhub.override {
    extraLibs = pkgs: with pkgs; [
      openssl_1_1
    ];
  })
```

it was not working then.

Now when I use 

```nix
  (unityhub.override {
    extraLibs = pkgs: with pkgs; [
      openssl_1_1
    ];
  })
```
it does work

who knows, I just decided to try that and it seems to work so I am very confused but at least its working lol
