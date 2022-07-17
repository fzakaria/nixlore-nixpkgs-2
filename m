From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stow: add sarcasticadmin as maintainer
Date: Sun, 17 Jul 2022 02:15:09 +0000
Message-ID: <181781.rc922759507@nixpkgs.nixlore.dev>
In-Reply-To: <181781.patch.58b77ae7c89a@nixpkgs.nixlore.dev>
References: <181781@nixpkgs.nixlore.dev> <181781.patch.58b77ae7c89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181781#discussion_r922759507
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/stow/default.nix b/pkgs/tools/misc/stow/default.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation {
>  
>    doCheck = true;
>  
> -  meta = {
> +  meta =  with lib; {

```suggestion
  meta = with lib; {
```
