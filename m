From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 114.0.5735.133 -> 114.0.5735.198
Date: Wed, 28 Jun 2023 18:21:09 +0000
Message-ID: <240224.c1611880715@nixpkgs.nixlore.dev>
In-Reply-To: <240224@nixpkgs.nixlore.dev>
References: <240224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240224#issuecomment-1611880715
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol yes, that tends to happen with Chromium due to the very long build time. If you click on the "Details" link (https://github.com/NixOS/nixpkgs/pull/240224/checks?check_run_id=14608699986) you can see that the build ends with a timeout:
```
[52836/52837] AR obj/headless/libheadless_shell_lib.a
error: building of '/nix/store/cmpqy9ga4kzwjv6z7krbj9wbcnhks0q2-chromium-unwrapped-114.0.5735.198.drv!out,sandbox' from .drv file timed out after 3600 seconds
error: 1 dependencies of derivation '/nix/store/4kmdbvddwjahb552ip9c01j1qk79k6gm-chromium-114.0.5735.198.drv' failed to build
```

Thanks for checking the CI test status though :)
