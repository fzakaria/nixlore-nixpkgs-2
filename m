From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd-ui: unstable-2023-07-03 -> 0.2
Date: Mon, 09 Oct 2023 18:18:16 +0000
Message-ID: <260036.rc1350651196@nixpkgs.nixlore.dev>
In-Reply-To: <260036.patch.647bf34a6500@nixpkgs.nixlore.dev>
References: <260036@nixpkgs.nixlore.dev> <260036.patch.647bf34a6500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260036#discussion_r1350651196
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/ui.nix b/pkgs/tools/admin/lxd/ui.nix
> @@ -6,19 +6,19 @@
> [...]
> +  version = "0.2";
>  
>    src = fetchFromGitHub {
>      owner = "canonical";
>      repo = "lxd-ui";
> -    rev = "c2e819a027d440cbb1cb9d450aad280dde68e231";
> -    sha256 = "sha256-lEzGACSv6CpxnfkOcsdPrH6KRKDkoKv63m8Gsodk8uc=";
> +    rev = "0.2";

```suggestion
    rev = "refs/tags/${version}";
```
