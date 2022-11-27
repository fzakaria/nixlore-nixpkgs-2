From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{11,12,13,14}: remove stdenv override
Date: Sun, 27 Nov 2022 13:00:40 +0000
Message-ID: <184408.r1194981829@nixpkgs.nixlore.dev>
In-Reply-To: <184408@nixpkgs.nixlore.dev>
References: <184408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184408#pullrequestreview-1194981829
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine to me - thanks for the cleanup.

I'd improve the commit message though as it's confusing (IMO).

A minimal version could look like this (we could also update it when merging):
```
llvmPackages_{11,12,13,14}: remove old stdenv override for i686

This doesn't seem required anymore.
```

Something more verbose would of course also be nice (e.g., mention that it affects x86_64 because some packages like Steam depend on i686 packages, that it's unclear if it was ever required, etc.) but the `is affecting NixOS x86_64` is confusing without context.

Reviewed-by: primeos <primeos@users.noreply.github.com>
