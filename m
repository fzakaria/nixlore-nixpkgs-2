From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pprof: 2018-08-15 -> 2021-09-30
Date: Tue, 05 Oct 2021 21:47:47 +0000
Message-ID: <138721.rc722731650@nixpkgs.nixlore.dev>
In-Reply-To: <138721.patch.2acc86a2f1e3@nixpkgs.nixlore.dev>
References: <138721@nixpkgs.nixlore.dev> <138721.patch.2acc86a2f1e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138721#discussion_r722731650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/pprof/default.nix b/pkgs/development/tools/profiling/pprof/default.nix
> @@ -1,33 +1,43 @@
> [...]
>  
> -  goPackagePath = "github.com/google/pprof";
> -
> -  src = fetchgit {
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "pprof";
>      inherit rev;

```suggestion
    rev = "7fe48b4c820be13151ae35ce5a5e3f54f1b53eef";
```
