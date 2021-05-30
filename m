From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 17:40:36 +0000
Message-ID: <123287.rc642106874@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.97f534609018@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.97f534609018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642106874
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/pipeworld/default.nix b/pkgs/applications/window-managers/pipeworld/default.nix
> @@ -22,15 +16,21 @@ stdenv.mkDerivation rec {
> [...]
>    applRoot = pname;
>  
> -  buildInputs = [
> -    arcan
> -    xarcan
> -  ];
> +  buildInputs = [ arcan xarcan ];
> +

```suggestion
   nativeBuildInputs = [ copyDesktopItems ];
```

With this, the installation of desktopItem is done automagically. Just follow the model provided before.
