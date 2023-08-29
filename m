From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.11.0 -> 0.13.0
Date: Tue, 29 Aug 2023 23:09:19 +0000
Message-ID: <251955.rc1309437974@nixpkgs.nixlore.dev>
In-Reply-To: <251955.patch.12551fa13220@nixpkgs.nixlore.dev>
References: <251955@nixpkgs.nixlore.dev> <251955.patch.12551fa13220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251955#discussion_r1309437974
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -10,13 +10,13 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "rye";
> -  version = "0.11.0";
> +  version = "0.13.0";
>  
>    src = fetchFromGitHub {
>      owner = "mitsuhiko";
>      repo = pname;

```suggestion
     repo = "rye";
```
