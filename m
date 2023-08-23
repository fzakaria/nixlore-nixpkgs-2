From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Wed, 23 Aug 2023 20:25:19 +0000
Message-ID: <250344.rc1303506060@nixpkgs.nixlore.dev>
In-Reply-To: <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1303506060
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,64 @@
> [...]
> +
> +For most packages, we expect committers to wait at least a week before merging
> +changes not endorsed by a package maintainer (which may be themselves). This should leave enough time
> +for the maintainers to provide feedback.
> +
> +For critical packages, this convention needs to be negociated with the
> +maintainer. A critical package is one that causes mass-rebuild, or where an
> +author is listed in the CODEOWNERS file.

```suggestion
author is listed in the [`CODEOWNERS`](../.github/CODEOWNERS) file.
```
