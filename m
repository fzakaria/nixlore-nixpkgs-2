From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cartridges: 2.2.1 -> 2.3
Date: Thu, 31 Aug 2023 00:30:14 +0000
Message-ID: <252415.rc1310972705@nixpkgs.nixlore.dev>
In-Reply-To: <252415.patch.ca70b0e9ddbd@nixpkgs.nixlore.dev>
References: <252415@nixpkgs.nixlore.dev> <252415.patch.ca70b0e9ddbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252415#discussion_r1310972705
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -12,13 +12,13 @@
> [...]
> +  version = "2.3";
>  
>    src = fetchFromGitHub {
>      owner = "kra-mo";
>      repo = "cartridges";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-LCO3GSRNi1alP9rRwBAfVAF49i4FmhsMOG9LW4PGB3s=";
> +    sha256 = "sha256-d0c0043kssPvGxs6FygDkTKZoYtFge2cH4MIhz2vVYk=";

```suggestion
    hash = "sha256-d0c0043kssPvGxs6FygDkTKZoYtFge2cH4MIhz2vVYk=";
```
