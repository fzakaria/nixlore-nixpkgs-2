From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pprof: 2018-08-15 -> 2021-09-30
Date: Fri, 01 Oct 2021 14:05:37 +0000
Message-ID: <138721.rc720277496@nixpkgs.nixlore.dev>
In-Reply-To: <138721.patch.2acc86a2f1e3@nixpkgs.nixlore.dev>
References: <138721@nixpkgs.nixlore.dev> <138721.patch.2acc86a2f1e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138721#discussion_r720277496
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/pprof/default.nix b/pkgs/development/tools/profiling/pprof/default.nix
> @@ -1,33 +1,44 @@
> [...]
> +  rev = "02619b876842e0d0afb5e5580d3a374dad740edb";
>  
>    src = fetchgit {
>      inherit rev;
>      url = "git://github.com/google/pprof";
> -    sha256 = "1nvzwcj6h4q0lsjlri3bym4axgv848w3xz57iz5p0wz9lcd5jsmf";
> +    sha256 = "0j9y1a8hcbmd6rk0lmlqlxyzbnn9a0qnfh3g78cyip3wk9z47p0d";
>    };

Will be nice to switch to `fetchFromGitHub`.
