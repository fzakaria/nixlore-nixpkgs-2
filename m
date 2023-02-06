From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitizen: 2.39.1 -> 2.41.0
Date: Mon, 06 Feb 2023 05:49:33 +0000
Message-ID: <212810.rc1096967726@nixpkgs.nixlore.dev>
In-Reply-To: <212810.patch.59d055ba9719@nixpkgs.nixlore.dev>
References: <212810@nixpkgs.nixlore.dev> <212810.patch.59d055ba9719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212810#discussion_r1096967726
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/commitizen/default.nix b/pkgs/applications/version-management/commitizen/default.nix
> @@ -26,13 +26,13 @@
> [...]
> +  version = "2.40.0";
>  
>    src = fetchFromGitHub {
>      owner = "commitizen-tools";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-QQIYyg2zwV7cfFxGHVsLiTRBgTGs3O7OJcmURvfY3LQ=";
> +    hash = "sha256-Qo5n4hZYu0c28N3XUc9XzEbc4wcn4Wd4VsHXKcdlT4Q=";

```suggestion
    hash = "sha256-wNbH5iXNLNgsiWsjC2u2eyg0f8gHM5q3HGOxhB/E+vM=";
```

looks like it is a resolution for the failing build.
