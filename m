From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetch9front: init
Date: Sun, 23 Jul 2023 16:14:01 +0000
Message-ID: <244010.rc1271475123@nixpkgs.nixlore.dev>
In-Reply-To: <244010.patch.5dde2776d32b@nixpkgs.nixlore.dev>
References: <244010@nixpkgs.nixlore.dev> <244010.patch.5dde2776d32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244010#discussion_r1271475123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -12,6 +12,7 @@
>  , branch ? null
>  , stableVersion ? false # Use version format according to RFC 107 (i.e. LAST_TAG+date=YYYY-MM-DD)
>  , tagPrefix ? "" # strip this prefix from a tag name when using stable version
> +, deepClone ? false

```suggestion
, shallowClone ? true
```
