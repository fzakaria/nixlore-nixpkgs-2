From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preload: init at 0.6.4
Date: Fri, 18 Mar 2022 17:17:46 +0000
Message-ID: <141583.rc830202987@nixpkgs.nixlore.dev>
In-Reply-To: <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
References: <141583@nixpkgs.nixlore.dev> <141583.patch.ed2b4b3cd715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141583#discussion_r830202987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      --replace "logdir='\''${localstatedir}/log'" "logdir='\''${localstatedir}/log/preload'"
> +  '';
> +
> +  # loops '0kb available for preloading, using 0kb of it'
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "http://sourceforge.net/projects/preload";

```suggestion
    homepage = "https://sourceforge.net/projects/preload/";
```
