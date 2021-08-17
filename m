From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidel: 0.9.6 -> 0.9.8, refactor
Date: Tue, 17 Aug 2021 01:07:07 +0000
Message-ID: <134267.rc689959327@nixpkgs.nixlore.dev>
In-Reply-To: <134267.rc689550396@nixpkgs.nixlore.dev>
References: <134267@nixpkgs.nixlore.dev> <134267.rc689550396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134267#discussion_r689959327
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xidel/default.nix b/pkgs/tools/text/xidel/default.nix
> @@ -1,48 +1,91 @@
> [...]
> +    patchShebangs build.sh
> +    patchShebangs tests/test.sh
> +    patchShebangs tests/tests-file-module.sh
> +    patchShebangs tests/tests.sh
> +    patchShebangs tests/downloadTest.sh
> +    patchShebangs tests/downloadTests.sh
> +    patchShebangs tests/zorbajsoniq.sh
> +    patchShebangs tests/zorbajsoniq/download.sh

Done.
