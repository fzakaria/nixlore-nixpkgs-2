From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling aarch64-multiplatform elm package returns Error "attribute 'runtimeShell' missing"
Date: Fri, 02 Sep 2022 16:30:07 +0000
Message-ID: <188296.c1235697981@nixpkgs.nixlore.dev>
In-Reply-To: <188296@nixpkgs.nixlore.dev>
References: <188296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188296#issuecomment-1235697981
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway as a sanity check I also checked current master at 715fa052ab6a688cf6700fd489b56906fe975ad5

```
# nix-build -A pkgs.pkgsCross.aarch64-multiplatform-musl.pkgsStatic.elmPackages.elm --show-trace
```

I get the same error as above so I'm not sure if this change is required?
