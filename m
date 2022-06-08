From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Wed, 08 Jun 2022 16:49:37 +0000
Message-ID: <176892.rc892624896@nixpkgs.nixlore.dev>
In-Reply-To: <176892.r1000114504@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.r1000114504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r892624896
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/patch-limits.diff b/pkgs/development/compilers/mozart/patch-limits.diff
> @@ -0,0 +1,10 @@
> [...]
> +@@ -36,6 +36,7 @@
> + #include <cstdint>
> + #include <ostream>
> + #include <functional>
> ++#include <limits>
> + #include <memory>
> + #include <cassert>
> +

I think such a fix deserves an upstream PR rather than (or together with) a nixpkgs fix. Unless the issue is specific to the nixpkgs layout ?
