From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doas does not cross-compile
Date: Wed, 05 Apr 2023 12:39:17 +0000
Message-ID: <224490.c1497420124@nixpkgs.nixlore.dev>
In-Reply-To: <224490@nixpkgs.nixlore.dev>
References: <224490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224490#issuecomment-1497420124
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also missing something, since even 53dad94e874c9586e71decf82d972dfb640ef044 builds successfully for me :sweat_smile: 

```
$ nix-build -A pkgsCross.aarch64-multiplatform.doas
/nix/store/nizpkqa1xiijnj8fqdzv6wcz5n1j2cnf-doas-aarch64-unknown-linux-gnu-6.8.2
$ nix-build -A pkgsCross.aarch64-multiplatform-musl.doas
/nix/store/lz44law50ipjjindnlasrm8b605fp8yn-doas-aarch64-unknown-linux-musl-6.8.2
$ git rev-parse HEAD
53dad94e874c9586e71decf82d972dfb640ef044
```

Maybe you have some overlays somewhere messing with this?

Regardless, glad it's solved for you now :)
