From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add note about how to commit new maintainers-list.nix entry
Date: Sun, 03 Sep 2023 03:23:00 +0000
Message-ID: <248013.rc1314083363@nixpkgs.nixlore.dev>
In-Reply-To: <248013.patch.aa25691630cb@nixpkgs.nixlore.dev>
References: <248013@nixpkgs.nixlore.dev> <248013.patch.aa25691630cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248013#discussion_r1314083363
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -155,6 +155,10 @@ Many Nix packages are designed to run on multiple platforms. As such, it’s imp
> 
>  Packages with automated tests are much more likely to be merged in a timely fashion because it doesn’t require as much manual testing by the maintainer to verify the functionality of the package. If there are existing tests for the package, they should be run to verify your changes do not break the tests. Tests can only be run on Linux. For more details on writing and running tests, see the [section in the NixOS manual](https://nixos.org/nixos/manual/index.html#sec-nixos-tests).
> 
> +When adding yourself as maintainer, in the same pull request make a separate commit with the message `maintainers: add <handle>`.

```suggestion
When adding yourself as maintainer, in the same pull request, make a separate commit with the message `maintainers: add <handle>`.
```
