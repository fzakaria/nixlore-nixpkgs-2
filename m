From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: shellopts with execute + timeout
Date: Fri, 08 Apr 2022 14:03:53 +0000
Message-ID: <167838.rc846145526@nixpkgs.nixlore.dev>
In-Reply-To: <167838.patch.ed945aeb6e42@nixpkgs.nixlore.dev>
References: <167838@nixpkgs.nixlore.dev> <167838.patch.ed945aeb6e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167838#discussion_r846145526
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -159,34 +159,42 @@ The following methods are available on machine objects:
> [...]
> +
> +    Commands are run with `set -euo pipefail` set:
> +
> +    -   If several commands are separated by `;` and one fails, the
> +        command as a whole will fail.
> +
> +    -   For pipelines, the last non-zero exit status will be returned
> +        (if there is one, zero will be returned otherwise).

```suggestion
        (if there is one; otherwise zero will be returned).
```
