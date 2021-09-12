From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] telfhash: unstable-2021-01-29 -> 0.9.8
Date: Sun, 12 Sep 2021 19:31:29 +0000
Message-ID: <137305.rc706882548@nixpkgs.nixlore.dev>
In-Reply-To: <137305.patch.dc56de2d1aab@nixpkgs.nixlore.dev>
References: <137305@nixpkgs.nixlore.dev> <137305.patch.dc56de2d1aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137305#discussion_r706882548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telfhash/default.nix b/pkgs/development/python-modules/telfhash/default.nix
> @@ -2,32 +2,34 @@
> [...]
> +  version = "0.9.8";
>  
>    src = fetchFromGitHub {
>      owner = "trendmicro";
>      repo = "telfhash";
> -    rev = "b5e398e59dc25a56a28861751c1fccc74ef71617";
> -    sha256 = "jNu6qm8Q/UyJVaCqwFOPX02xAR5DwvCK3PaH6Fvmakk=";
> +    rev = "$v{version}";

```suggestion
    rev = "v${version}";
```
