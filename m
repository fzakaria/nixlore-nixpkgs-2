From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: cleanup
Date: Thu, 09 Jun 2022 23:39:07 +0000
Message-ID: <173913.rc894040177@nixpkgs.nixlore.dev>
In-Reply-To: <173913.patch.eb31cd04f1ac@nixpkgs.nixlore.dev>
References: <173913@nixpkgs.nixlore.dev> <173913.patch.eb31cd04f1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173913#discussion_r894040177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
> @@ -1,22 +1,30 @@
> [...]
>  , qt5Support ? false
>  , withLibdnssdCompat ? false
>  , python ? null
> -, withPython ? false }:
> +, withPython ? false
> +}:
>  
>  assert qt4Support -> qt4 != null;

```suggestion
```
