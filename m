From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wizer: init at 1.4.0
Date: Tue, 02 Aug 2022 02:36:11 +0000
Message-ID: <184597.rc935061478@nixpkgs.nixlore.dev>
In-Reply-To: <184597.patch.2dc5ed7cdd7d@nixpkgs.nixlore.dev>
References: <184597@nixpkgs.nixlore.dev> <184597.patch.2dc5ed7cdd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184597#discussion_r935061478
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wizer/default.nix b/pkgs/development/tools/wizer/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, rustPlatform, fetchCrate }:

```suggestion
{ lib, stdenv, rustPlatform, fetchCrate }:
```
