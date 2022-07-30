From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Sat, 30 Jul 2022 16:06:14 +0000
Message-ID: <180732.rc933852961@nixpkgs.nixlore.dev>
In-Reply-To: <180732.patch.ff519d504c74@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.patch.ff519d504c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r933852961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -1,135 +1,228 @@
> [...]
> +    copyDesktopItems
> 
> -  nativeBuildInputs = [ cmake ];
> -  buildInputs = [
> -    bash
> +    cmake
>      pkg-config
> +

```suggestion
```
we don't do spacing in inputs
