From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-qt: Add homepage.
Date: Sun, 30 Aug 2020 17:50:51 +0000
Message-ID: <96678.rc479797322@nixpkgs.nixlore.dev>
In-Reply-To: <96678.patch.79b4e5b11fee@nixpkgs.nixlore.dev>
References: <96678@nixpkgs.nixlore.dev> <96678.patch.79b4e5b11fee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96678#discussion_r479797322
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
> @@ -38,6 +38,7 @@ let
>  
>      meta = with stdenv.lib; {
>        description = "Neovim client library and GUI, in Qt5";
> +      homepage = https://github.com/equalsraf/neovim-qt;

rfc 45
```suggestion
      homepage = "https://github.com/equalsraf/neovim-qt";
```
