From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: 2.1.48 -> 2.1.49
Date: Fri, 05 Feb 2021 12:29:20 +0000
Message-ID: <112020.rc570934460@nixpkgs.nixlore.dev>
In-Reply-To: <112020.patch.607e239d75c4@nixpkgs.nixlore.dev>
References: <112020@nixpkgs.nixlore.dev> <112020.patch.607e239d75c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112020#discussion_r570934460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/mailcap/default.nix b/pkgs/data/misc/mailcap/default.nix
> @@ -1,23 +1,23 @@
> [...]
> -    gzip mailcap.4
> +    gzip mailcap.5
>      sh generate-nginx-mimetypes.sh < mime.types > nginx-mime.types
> 
>      install -D -m0644 nginx-mime.types $out/etc/nginx/mime.types
>      install -D -m0644 -t $out/etc mailcap mime.types
> -    install -D -m0644 -t $out/share/man/man4 mailcap.4.gz
> +    install -D -m0644 -t $out/share/man/man5 mailcap.5.gz

```suggestion
    installManPage mailcap.5
```
