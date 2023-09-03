From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] remnote: refactor code
Date: Sun, 03 Sep 2023 19:57:04 +0000
Message-ID: <251774.rc1314309364@nixpkgs.nixlore.dev>
In-Reply-To: <251774.patch.1f544402befa@nixpkgs.nixlore.dev>
References: <251774@nixpkgs.nixlore.dev> <251774.patch.1f544402befa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251774#discussion_r1314309364
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
> @@ -1,19 +1,47 @@
> [...]
>    pname = "remnote";
> -  version = "1.12.9";
> -
> +  version = "1.12.22";
>    src = fetchurl {
>      url = "https://download.remnote.io/remnote-desktop/RemNote-${version}.AppImage";
> -    sha256 = "sha256-ZBo7yxbTS+2pWecbPGxp0UMy16HRMwuuUUejb6DUHic=";
> +    sha256 = "sha256-lsTs9Xf0gDRvHQkteNu2JK2eZvF7XK0ryZZgMwTRWvk=";

```suggestion
    hash = "sha256-lsTs9Xf0gDRvHQkteNu2JK2eZvF7XK0ryZZgMwTRWvk=";
```
