From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Sat, 11 Dec 2021 16:10:49 +0000
Message-ID: <149689.rc767168737@nixpkgs.nixlore.dev>
In-Reply-To: <149689.patch.023fa7b9239e@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.patch.023fa7b9239e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r767168737
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -151,7 +151,7 @@ rec {
>  
>            _module.freeformType = mkOption {
>              # Disallow merging for now, but could be implemented nicely with a `types.optionType`

```suggestion
            # Disallow merging for now, but could be implemented nicely with a `types.optionType`
```

Isn't this implemented now?
