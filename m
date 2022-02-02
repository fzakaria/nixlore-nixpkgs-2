From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: 0.pre+date=2021-12-16 -> 0.pre+date=2022-01-18
Date: Wed, 02 Feb 2022 12:20:33 +0000
Message-ID: <157838.rc797549271@nixpkgs.nixlore.dev>
In-Reply-To: <157838.patch.c559795c0fd8@nixpkgs.nixlore.dev>
References: <157838@nixpkgs.nixlore.dev> <157838.patch.c559795c0fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157838#discussion_r797549271
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
> @@ -21,13 +21,13 @@
>  
>  mkDerivation rec {
>    pname = "duckstation";
> -  version = "0.pre+date=2021-12-16";
> +  version = "unstable-2022-01-18";

```suggestion
  version = "0.pre+date=2022-01-18";
```
