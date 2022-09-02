From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smart-wallpaper: init at unstable-2022-09-01
Date: Fri, 02 Sep 2022 07:09:30 +0000
Message-ID: <189301.rc961356710@nixpkgs.nixlore.dev>
In-Reply-To: <189301.patch.e3887562bc1b@nixpkgs.nixlore.dev>
References: <189301@nixpkgs.nixlore.dev> <189301.patch.e3887562bc1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189301#discussion_r961356710
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/smart-wallpaper/default.nix b/pkgs/tools/X11/smart-wallpaper/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv

```suggestion
{ stdenvNoCC
```
