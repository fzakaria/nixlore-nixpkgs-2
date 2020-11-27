From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: init at 0.14.0
Date: Fri, 27 Nov 2020 19:59:51 +0000
Message-ID: <98479.rc531750711@nixpkgs.nixlore.dev>
In-Reply-To: <98479.rc531476315@nixpkgs.nixlore.dev>
References: <98479@nixpkgs.nixlore.dev> <98479.rc531476315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98479#discussion_r531750711
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/megapixels/default.nix b/pkgs/applications/graphics/megapixels/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv
> +, lib

Why, is that a new packaging rule? There's plenty of existing packages in Nixpkgs that use both for convenience.

```
↪ grep -rin "{ stdenv, lib," pkgs/ | wc -l
631
```
