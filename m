From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellaris: init at 3.1.2.50367
Date: Mon, 15 Nov 2021 12:01:10 +0000
Message-ID: <141610.rc749261154@nixpkgs.nixlore.dev>
In-Reply-To: <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
References: <141610@nixpkgs.nixlore.dev> <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141610#discussion_r749261154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgog/default.nix b/pkgs/build-support/fetchgog/default.nix
> @@ -0,0 +1,17 @@
> +{ requireFile }:
> +
> +# How to find slug:
> +# Go to the downloads page on your GOG account, hover over the game installer
> +# download link, and check the part of the path following "downloads/".
> +{ slug, filename, sha256 }:
> +requireFile rec {

```suggestion
{ slug, filename, sha256 }:

requireFile rec {
```
