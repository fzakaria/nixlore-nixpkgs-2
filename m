From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: Optional TLS support & other changes
Date: Tue, 05 Sep 2023 22:17:51 +0000
Message-ID: <243131.rc1316476039@nixpkgs.nixlore.dev>
In-Reply-To: <243131.patch.04a8a0924929@nixpkgs.nixlore.dev>
References: <243131@nixpkgs.nixlore.dev> <243131.patch.04a8a0924929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243131#discussion_r1316476039
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/riemann-c-client/default.nix b/pkgs/tools/misc/riemann-c-client/default.nix
> @@ -1,27 +1,39 @@
> [...]
>    pname = "riemann-c-client";
> -  version = "1.10.5";
> +  version = "2.1.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "algernon";
> -    repo = "riemann-c-client";
> +  src = fetchgit {

Please consider using this one:

```suggestion
  src = fetchFromGitea {
```
