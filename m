From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-format: init at 0.50400.0
Date: Wed, 13 Oct 2021 20:20:22 +0000
Message-ID: <141422.c942689256@nixpkgs.nixlore.dev>
In-Reply-To: <141422@nixpkgs.nixlore.dev>
References: <141422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141422#issuecomment-942689256
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A swift-format                                                                                   
these derivations will be built:
  /nix/store/y772j77dmsgpcv95710ka2m3qj48qn5b-swift-format-5.4.drv
building '/nix/store/y772j77dmsgpcv95710ka2m3qj48qn5b-swift-format-5.4.drv'...
unpacking sources
patching sources
configuring
building
error: unknown option --cache-path; use --help to list available options
Did you mean --package-path?
builder for '/nix/store/y772j77dmsgpcv95710ka2m3qj48qn5b-swift-format-5.4.drv' failed with exit code 1
error: build of '/nix/store/y772j77dmsgpcv95710ka2m3qj48qn5b-swift-format-5.4.drv' failed
```

```
$ swift --version                                                                                             
Apple Swift version 5.3.2 (swiftlang-1200.0.45 clang-1200.0.32.28)
Target: x86_64-apple-darwin19.6.0
```
