From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add webcatalog.nix
Date: Wed, 09 Dec 2020 19:07:42 +0000
Message-ID: <106458.rc539571789@nixpkgs.nixlore.dev>
In-Reply-To: <106458.patch.d68b7340cbdd@nixpkgs.nixlore.dev>
References: <106458@nixpkgs.nixlore.dev> <106458.patch.d68b7340cbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106458#discussion_r539571789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/webcatalog/generic.nix b/pkgs/applications/networking/webcatalog/generic.nix
> @@ -0,0 +1,65 @@
> +{ stdenv, lib, makeDesktopItem

```suggestion
{ stdenv, makeDesktopItem
```

Please only use stdenv or lib. You can replace the usages of lib with stdenv.lib.
