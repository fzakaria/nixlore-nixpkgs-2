From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 14:32:15 +0000
Message-ID: <242681.c1635953545@nixpkgs.nixlore.dev>
In-Reply-To: <242681@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#issuecomment-1635953545
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice that the Darwin build is failing... 

```
> xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
       > ld: library not found for -ladwaita-1.3 (this usually means you need to install the development package for libadwaita-1.3)
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       > Error: execution of command failed with exit status 1: clang "${@}" -o /private/tmp/nix-build-Collision-3.5.0.drv-0/source/bin/collision  -rdynamic -L/nix/store/3iqhlr8s45mna8lr6ak70m6ahmmxl622-boehm-gc-8.2.2/lib -L/nix/store/6wdqgqsy9mw0h2a654ak1spbl317d9n0-pcre2-10.42/lib -L/nix/store/kcigkasqrzkwv2jzl691a7gjnx0fimmh-libevent-2.1.12/lib -L/nix/store/ck4y4f5hyya9cgnf5k00dvh3lc07snna-libyaml-0.2.5/lib -L/nix/store/zjvf5s5mj7vk7bclm6ygvszqhv3c3rhy-zlib-1.2.13/lib -L/nix/store/iafvmgzmv0i2xjkjrn4jy1bqjnpip8sf-libxml2-2.10.4/lib -L/nix/store/vzxmmsd27cjx7ac9hlyhc2p8s9p6f928-openssl-3.0.9/lib -L/nix/store/5xpnv5p68vksd9crxpffzx8m31lmh2xz-libiconv-50/lib `command -v pkg-config > /dev/null && pkg-config --libs --silence-errors libssl || printf %s '-lssl -lcrypto'` `command -v pkg-config > /dev/null && pkg-config --libs --silence-errors libcrypto || printf %s '-lcrypto'` -ladwaita-1.3 -lgtk-4 -lgtk-4 -l-2.76 -l-2.76 -l-2.76 -lpcre2-8 -lgc -levent_pthreads -levent -liconv
       For full logs, run 'nix log /nix/store/zvaiaky3ikg45k8yam875zhmhi9dawjx-Collision-3.5.0.drv'.
```

Is it an expected behavior?
