From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Mon, 12 Apr 2021 02:11:12 +0000
Message-ID: <110832.rc611288441@nixpkgs.nixlore.dev>
In-Reply-To: <110832.patch.77a6477b9d74@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev> <110832.patch.77a6477b9d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#discussion_r611288441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hg-git/default.nix b/pkgs/development/python-modules/hg-git/default.nix
> @@ -4,33 +4,28 @@
> [...]
>  
>    meta = with lib; {
>      description = "Push and pull from a Git server using Mercurial";
>      homepage = "http://hg-git.github.com/";
> -    maintainers = with maintainers; [ koral ];
> -    license = licenses.gpl2;
> +    maintainers = with maintainers; [ koral holgerpeters ];
> +    license = lib.licenses.gpl2Only;

```suggestion
    license = licenses.gpl2Only;
```

not required because of the with lib.
