From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sat, 11 Jul 2020 22:11:38 +0000
Message-ID: <92965.c657137763@nixpkgs.nixlore.dev>
In-Reply-To: <92965@nixpkgs.nixlore.dev>
References: <92965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92965#issuecomment-657137763
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course :-)

It should just be enough to replace L21-L29 with a
```
// #cgo pkg-config: libpcsclite
```

I propose sending a patch upstream to https://github.com/go-piv/piv-go, and then applying it locally in the yubikey-agent derivation, until it's merged and trickled downstream.
