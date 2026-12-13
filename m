From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] syncyomi: 1.1.8 -> 1.9.1
Date: Sun, 13 Dec 2026 15:48:17 +0000
Message-ID: <601881.rc4904883356@nixpkgs.nixlore.dev>
In-Reply-To: <601881.patch.0da33f0e2cda@nixpkgs.nixlore.dev>
References: <601881@nixpkgs.nixlore.dev> <601881.patch.0da33f0e2cda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601881#discussion_r4904883356
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213154817.ReRrl-BnyNQ2ofO0I8hcYSQCUHmAdpEvcrbu6zxO35I@z>

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -97,12 +47,55 @@ buildGoModule (finalAttrs: {
> [...]
> +  };
>  
>    meta = {
>      description = "Open-source project to synchronize Tachiyomi manga reading progress and library across multiple devices";
> -    homepage = "https://github.com/SyncYomi/SyncYomi";
> -    changelog = "https://github.com/SyncYomi/SyncYomi/releases/tag/v${finalAttrs.version}";
> +    homepage = "https://github.com/syncyomi/syncyomi";
> +    changelog = "https://github.com/syncyomi/syncyomi/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/syncyomi/syncyomi/releases/tag/${finalAttrs.src.tag}";
```
