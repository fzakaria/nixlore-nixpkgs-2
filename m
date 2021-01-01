From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-git: 20180602 -> 20200303
Date: Fri, 01 Jan 2021 19:21:12 +0000
Message-ID: <108150.rc550797869@nixpkgs.nixlore.dev>
In-Reply-To: <108150.patch.910067efb666@nixpkgs.nixlore.dev>
References: <108150@nixpkgs.nixlore.dev> <108150.patch.910067efb666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108150#discussion_r550797869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/git.nix b/pkgs/applications/window-managers/dwm/git.nix
> @@ -1,16 +1,18 @@
> [...]
> -in
> +with stdenv.lib;
>  
> -stdenv.mkDerivation {
> +let name = "dwm-git-20200303";
> +
> +in stdenv.mkDerivation {
>    inherit name;

```suggestion
stdenv.mkDerivation {
  pname = "dwm-git";
  version = "20200303";
```
