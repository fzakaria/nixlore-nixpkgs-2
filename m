From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.26.2 -> 0.26.5
Date: Mon, 05 Dec 2022 03:59:50 +0000
Message-ID: <204587.c1336712190@nixpkgs.nixlore.dev>
In-Reply-To: <204587@nixpkgs.nixlore.dev>
References: <204587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204587#issuecomment-1336712190
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 204587` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- kitty
```
       > clang -MMD -DNDEBUG -D_GLFW_COCOA -D_GLFW_BUILD_DLL -DGL_SILENCE_DEPRECATION -Wextra -Wfloat-conversion -Wno-missing-field-initializers -Wall -Wstrict-prototypes -std=c11 -pedantic-errors -Werror -O3 -fwrapv -fstack-protector-strong -pipe -fvisibility=hidden -D_FORTIFY_SOURCE=2 -DKITTY_HAS_RS_SIG_ARGS -fPIC -c glfw/cocoa_window.m -o build/glfw-cocoa-cocoa_window.m.o
       > glfw/cocoa_window.m:34:9: fatal error: 'UniformTypeIdentifiers/UniformTypeIdentifiers.h' file not found
       > #import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>
       >         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > 1 error generated.
```
