From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Thu, 08 Jul 2021 15:03:50 +0000
Message-ID: <123287.rc666279299@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.97f534609018@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.97f534609018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r666279299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/pipeworld/default.nix b/pkgs/applications/window-managers/pipeworld/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    arcan
> +    makeWrapper
> +  ] ++ lib.optionals withXarcan [
> +    xarcan
> +  ];
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems

```suggestion
    copyDesktopItems
    makeWrapper
```
