From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: 1.79 -> 1.81.6; unbreak; name -> pname
Date: Thu, 03 Jun 2021 14:25:35 +0000
Message-ID: <120650.rc644839866@nixpkgs.nixlore.dev>
In-Reply-To: <120650.rc621205154@nixpkgs.nixlore.dev>
References: <120650@nixpkgs.nixlore.dev> <120650.rc621205154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120650#discussion_r644839866
X-GitHub-Login: alyssais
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

That website is out-of-date (says 1.79 is the current release), so I think it's probably best not to consider it the homepage
