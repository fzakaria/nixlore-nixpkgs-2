From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: add wrapPythonPrograms
Date: Mon, 02 Aug 2021 14:18:48 +0000
Message-ID: <132373.rc681011247@nixpkgs.nixlore.dev>
In-Reply-To: <132373.patch.507d310cdad3@nixpkgs.nixlore.dev>
References: <132373@nixpkgs.nixlore.dev> <132373.patch.507d310cdad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132373#discussion_r681011247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -64,7 +63,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    nativeBuildInputs = [
> -    python3
> +    python3Packages.python

```suggestion
    python3
```
