From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmv: 1.01b -> 2.0
Date: Wed, 17 Mar 2021 19:10:22 +0000
Message-ID: <116518.rc596309712@nixpkgs.nixlore.dev>
In-Reply-To: <116518.patch.4b907c88918a@nixpkgs.nixlore.dev>
References: <116518@nixpkgs.nixlore.dev> <116518.patch.4b907c88918a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116518#discussion_r596309712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mmv/default.nix b/pkgs/tools/misc/mmv/default.nix
> @@ -1,49 +1,28 @@
> [...]
> +  buildInputs = [ gnulib ];
>  
>    meta = {
>      homepage = "http://linux.maruhn.com/sec/mmv.html";
>      description = "Utility for wildcard renaming, copying, etc";
> -    license = lib.licenses.gpl2;
> -    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl3Plus;

```
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?
```
