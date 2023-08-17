From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitless: 0.8.8 -> 0.9.17
Date: Thu, 17 Aug 2023 19:34:16 +0000
Message-ID: <249787.rc1297652834@nixpkgs.nixlore.dev>
In-Reply-To: <249787.patch.51f2cfd303c4@nixpkgs.nixlore.dev>
References: <249787@nixpkgs.nixlore.dev> <249787.patch.51f2cfd303c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249787#discussion_r1297652834
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitless/default.nix b/pkgs/applications/version-management/gitless/default.nix
> @@ -5,14 +5,14 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "gitless-vcs";
> +    owner = "goldstar611";
>      repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-xo5EWtP2aN8YzP8ro3bnxZwUGUp0PHD0g8hk+Y+gExE=";
> +    rev = "${version}";

```suggestion
    rev = version;
```

> Unnecessary string conversions should be avoided.

See https://ryantm.github.io/nixpkgs/contributing/coding-conventions/
