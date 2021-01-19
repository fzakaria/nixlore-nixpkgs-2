From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tecoc: 20150606 -> unstable-2020-11-03
Date: Tue, 19 Jan 2021 15:38:15 +0000
Message-ID: <109848.rc560270709@nixpkgs.nixlore.dev>
In-Reply-To: <109848@nixpkgs.nixlore.dev>
References: <109848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109848#discussion_r560270709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -5,13 +5,29 @@
>     for each package in a separate file: the call to the function would
>     be almost as must code as the function itself. */
>  
> -{ fetchurl, stdenv, lua, unzip, pkg-config

I would prefer it if you would revert this change here.
