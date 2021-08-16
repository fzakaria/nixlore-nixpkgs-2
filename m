From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidel: 0.9.6 -> 0.9.8, refactor
Date: Mon, 16 Aug 2021 13:44:26 +0000
Message-ID: <134267.rc689550396@nixpkgs.nixlore.dev>
In-Reply-To: <134267.patch.46dfe60304a1@nixpkgs.nixlore.dev>
References: <134267@nixpkgs.nixlore.dev> <134267.patch.46dfe60304a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134267#discussion_r689550396
X-GitHub-Login: SuperSandro2000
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

```suggestion
    patchShebangs \
      build.sh \
      tests/test.sh \
      tests/tests-file-module.sh \
      tests/tests.sh \
      tests/downloadTest.sh \
      tests/downloadTests.sh \
      tests/zorbajsoniq.sh \
      tests/zorbajsoniq/download.sh
```
