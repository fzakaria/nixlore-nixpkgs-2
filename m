From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thiefmd: 0.2.4 -> 0.2.5-stability
Date: Mon, 09 May 2022 14:17:25 +0000
Message-ID: <172024.rc868066194@nixpkgs.nixlore.dev>
In-Reply-To: <172024.patch.2068caca6e0c@nixpkgs.nixlore.dev>
References: <172024@nixpkgs.nixlore.dev> <172024.patch.2068caca6e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172024#discussion_r868066194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/thiefmd/default.nix b/pkgs/applications/editors/thiefmd/default.nix
> @@ -4,13 +4,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "thiefmd";
> -  version = "0.2.4";
> +  version = "0.2.5";
> +  version_code = "stability";

```suggestion
  version = "0.2.5-stability";
```
We can't do this?
