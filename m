From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auth0-cli: 0.11.10 -> 0.13.1
Date: Fri, 13 Jan 2023 01:11:45 +0000
Message-ID: <210053.rc1068821458@nixpkgs.nixlore.dev>
In-Reply-To: <210053.patch.2ce07e407808@nixpkgs.nixlore.dev>
References: <210053@nixpkgs.nixlore.dev> <210053.patch.2ce07e407808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210053#discussion_r1068821458
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/auth0-cli/default.nix b/pkgs/tools/admin/auth0-cli/default.nix
> @@ -1,17 +1,20 @@
> [...]
> +  version = "0.13.1";
>  
>    src = fetchFromGitHub {
>      owner = "auth0";
>      repo = "auth0-cli";
> -    rev = "v${version}";
> -    hash = "sha256-1/T2hpSNamorWFuaSBoLsGpe9I06HGew9S3yJsDLmLQ=";
> +    rev = "tags/release/v${version}";

??
