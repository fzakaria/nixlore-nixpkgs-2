From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: add support for darwin
Date: Tue, 31 May 2022 02:16:29 +0000
Message-ID: <173797.rc885151430@nixpkgs.nixlore.dev>
In-Reply-To: <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
References: <173797@nixpkgs.nixlore.dev> <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173797#discussion_r885151430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
> @@ -109,7 +163,7 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl2Plus;
>      description = "Fork of tightVNC, made in cooperation with VirtualGL";
>      maintainers = with lib.maintainers; [viric];
> -    platforms = with lib.platforms; linux;
> +    platforms = with lib.platforms; unix;

```suggestion
    platforms = lib.platforms.unix;
```
