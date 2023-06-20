From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inotify-tools: add fanotify support and refactor package expression
Date: Tue, 20 Jun 2023 09:47:30 +0000
Message-ID: <233767.rc1235020682@nixpkgs.nixlore.dev>
In-Reply-To: <233767.patch.2b37d66776e5@nixpkgs.nixlore.dev>
References: <233767@nixpkgs.nixlore.dev> <233767.patch.2b37d66776e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233767#discussion_r1235020682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/inotify-tools/default.nix b/pkgs/development/tools/misc/inotify-tools/default.nix
> @@ -1,16 +1,22 @@
> [...]
> -    rev = version;
> -    sha256 = "sha256-EYWVSgwoMjAlc/V5kv+2jfxEqWVW/lEoIxVd+ctEMsk=";
> +    rev = finalAttrs.version;
> +    hash = "sha256-EYWVSgwoMjAlc/V5kv+2jfxEqWVW/lEoIxVd+ctEMsk=";
>    };
>  
> +  fanotifySupport = true;
> +

```suggestion
```
