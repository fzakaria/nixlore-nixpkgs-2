From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris-unwrapped: 0.5.10 -> 0.5.10.1
Date: Tue, 19 Apr 2022 12:31:32 +0000
Message-ID: <169285.rc853005011@nixpkgs.nixlore.dev>
In-Reply-To: <169285.patch.d5b646502d9d@nixpkgs.nixlore.dev>
References: <169285@nixpkgs.nixlore.dev> <169285.patch.d5b646502d9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169285#discussion_r853005011
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -84,13 +84,13 @@ let
> [...]
> +  version = "0.5.10.1";
>  
>    src = fetchFromGitHub {
>      owner = "lutris";
>      repo = "lutris";
> -    rev = "v${version}";
> -    sha256 = "sha256-PrnULCdQXNZ9OTa00NVyqiTdKRRkAYBcDj7lMwEqkw4=";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
This is unnecessary. Just leaving it should work fine.
