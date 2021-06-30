From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 30 Jun 2021 01:00:25 +0000
Message-ID: <127736.rc661058025@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r661058025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -530,15 +548,15 @@ _activatePkgs
>  # with this information to the relevant env hook array, but bash
>  # doesn't have closures, so it's easier to just pass this in.
>  _addToEnv() {
> -    local -i depHostOffset depTargetOffset
> +    local depHostOffset depTargetOffset
>      local pkg

```suggestion
    local depHostOffset depTargetOffset pkg
```
