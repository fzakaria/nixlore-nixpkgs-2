From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Misc cleanups and minor formatting
Date: Mon, 08 Nov 2021 20:56:25 +0000
Message-ID: <145101.rc745086270@nixpkgs.nixlore.dev>
In-Reply-To: <145101.patch.284818cd17a6@nixpkgs.nixlore.dev>
References: <145101@nixpkgs.nixlore.dev> <145101.patch.284818cd17a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145101#discussion_r745086270
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jigdo/default.nix b/pkgs/applications/misc/jigdo/default.nix
> @@ -22,10 +21,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Download utility that can fetch files from several sources simultaneously";
>      homepage = "http://atterer.net/jigdo/";
> -    license = lib.licenses.gpl2;
> -    platforms = lib.platforms.unix;
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```
