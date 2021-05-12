From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: 21.4.0 -> 21.5.2
Date: Wed, 12 May 2021 16:39:54 +0000
Message-ID: <122600.rc631215734@nixpkgs.nixlore.dev>
In-Reply-To: <122600.patch.83e545362df5@nixpkgs.nixlore.dev>
References: <122600@nixpkgs.nixlore.dev> <122600.patch.83e545362df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122600#discussion_r631215734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,27 +1,28 @@
> [...]
> -  meta = with lib; {
> -    description = "Plain-text file notepad and todo-list manager with markdown support and ownCloud / Nextcloud integration";
> +  buildInputs = [ qtbase qtsvg qtdeclarative qtxmlpatterns qtwebsockets qtx11extras ]
> +    ++ lib.optionals stdenv.isLinux [ qtwayland ];
> 
> +  meta = with lib; {
> +    description = "Plain-text file notepad and todo-list manager with markdown support and Nextcloud integration.";
> +    longDescription = "QOwnNotes is a plain-text file notepad and todo-list manager with markdown support and Nextcloud / ownCloud integration.";

```suggestion
    description = "Plain-text file notepad and todo-list manager with markdown support and Nextcloud/ownCloud integration";
```
