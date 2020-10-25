From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.14.4 -> 0.15.0
Date: Sun, 25 Oct 2020 18:21:13 +0000
Message-ID: <101326.c716189516@nixpkgs.nixlore.dev>
In-Reply-To: <101326@nixpkgs.nixlore.dev>
References: <101326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101326#issuecomment-716189516
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://hydra.nixos.org/build/128739018 it only timed out at the the install checks:

```
checking for references to /build/ in /nix/store/f6jpcqz1rp82bhlnazdavsw4la9ypbfw-firefox-esr-unwrapped-78.4.0esr...
running install tests
Mozilla Firefox 78.4.0esr
```

According to our expression this looks like what I'd expect. Maybe Nix on those "hash" machines (which are probably all managed the same way) is a newer/different version with some bug?
