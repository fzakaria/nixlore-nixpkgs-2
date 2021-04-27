From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: 1.79 -> 1.81.6; unbreak; name -> pname
Date: Tue, 27 Apr 2021 13:24:56 +0000
Message-ID: <120650.rc621205154@nixpkgs.nixlore.dev>
In-Reply-To: <120650.patch.b88fe5ccafa0@nixpkgs.nixlore.dev>
References: <120650@nixpkgs.nixlore.dev> <120650.patch.b88fe5ccafa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120650#discussion_r621205154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/nvi/default.nix b/pkgs/applications/editors/nvi/default.nix
> @@ -1,56 +1,39 @@
> [...]
>    '';
> +  configureScript = "../dist/configure";
> +  configureFlags = [ "vi_cv_path_preserve=/tmp" ];
>  
> -  meta = {
> -    homepage = "http://www.bostic.com/vi/";
> +  meta = with lib; {
>      description = "The Berkeley Vi Editor";

```suggestion
    description = "The Berkeley Vi Editor";
    homepage = "https://sites.google.com/a/bostic.com/keithbostic/vi/";
```
