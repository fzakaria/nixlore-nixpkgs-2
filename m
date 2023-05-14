From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mangohud no longer appears when loading games
Date: Sun, 14 May 2023 15:47:56 +0000
Message-ID: <230978.c1546928782@nixpkgs.nixlore.dev>
In-Reply-To: <230978@nixpkgs.nixlore.dev>
References: <230978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230978#issuecomment-1546928782
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also try updating the headers externally; Mangohud's are really quite old. They use this weird meson wrap thingy rather than letting the distro provide it and it too is very out of date.

Also, this is the error we're getting:

```
INFO | LAYER:     Requested layer "VK_LAYER_MANGOHUD_overlay" was wrong bit-type.
```

(This is on 64-bit-only Mangohud.)
