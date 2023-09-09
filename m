From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 16.3.1 -> 16.3.2
Date: Sat, 09 Sep 2023 18:01:00 +0000
Message-ID: <254266.rc1320619528@nixpkgs.nixlore.dev>
In-Reply-To: <254266.patch.abe4c2d0034f@nixpkgs.nixlore.dev>
References: <254266@nixpkgs.nixlore.dev> <254266.patch.abe4c2d0034f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254266#discussion_r1320619528
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix b/pkgs/applications/version-management/gitlab/gitlab-pages/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "16.3.2";
>  
>    src = fetchFromGitLab {
>      owner = "gitlab-org";
>      repo = "gitlab-pages";
>      rev = "v${version}";
> -    sha256 = "sha256-gUUmUVBk6Ox4oKOef8RDqmW2Hs2wQL/lpbIEbwbzgHY=";
> +    sha256 = "sha256-1e3s+RLuNilNtsKzfKrsbAD0dzA87LbLH/c43CKh5EU=";

```suggestion
    hash = "sha256-1e3s+RLuNilNtsKzfKrsbAD0dzA87LbLH/c43CKh5EU=";
```
