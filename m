From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Thu, 05 Jan 2023 12:34:39 +0000
Message-ID: <209128.c1372160633@nixpkgs.nixlore.dev>
In-Reply-To: <209128@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#issuecomment-1372160633
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review on x86_64-darwin:
```
[1/0/1178 built, 1431/1436 copied (6496.8/9853.0 MiB), 1845.1/2356.9 MiB DL] building c-ares-1.18.1 (buildPhase):   CXX      ares-test-parse-ns.o
error: a 'x86_64-linux' with features {} is required to build '/nix/store/0jdnq8w7b58zhg3zcy7c1s68pkqzdy5j-absolute_shlib_path.patch.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}

4 packages marked as broken and skipped:
malcontent-ui python310Packages.pyfuse3 python39Packages.pyfuse3 rmfuse

1 package failed to build:
darwin.builder

error: build log of '/nix/store/54s4yhsblvpsn5ca7a8iyj9446d0cdv7-create-builder.drv' is not available
error: build log of '/nix/store/xcbk0v7qjmy2j42fsq49143sxgb4vfc5-create-builder' is not available
```
