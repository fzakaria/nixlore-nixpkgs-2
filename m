From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to pathType, pathIsDirectory and pathIsRegularFile
Date: Mon, 22 May 2023 08:34:46 +0000
Message-ID: <224834.rc1200154393@nixpkgs.nixlore.dev>
In-Reply-To: <224834.patch.d064d972f07b@nixpkgs.nixlore.dev>
References: <224834@nixpkgs.nixlore.dev> <224834.patch.d064d972f07b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224834#discussion_r1200154393
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/filesystem.sh b/lib/tests/filesystem.sh
> @@ -0,0 +1,85 @@
> +#!/usr/bin/env bash

```suggestion
#!/usr/bin/env bash

# Tests lib/filesystem.nix
# Run:
# [nixpkgs]$ lib/tests/filesystem.sh
# or:
# [nixpkgs]$ nix-build lib/tests/release.nix

```

Would be great to have more comments like this.
