From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcdproc: do not show the GPL on every start
Date: Thu, 08 Apr 2021 07:59:44 +0000
Message-ID: <118772.rc609423213@nixpkgs.nixlore.dev>
In-Reply-To: <118772.patch.cedd2dc34124@nixpkgs.nixlore.dev>
References: <118772@nixpkgs.nixlore.dev> <118772.patch.cedd2dc34124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118772#discussion_r609423213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/lcdproc/default.nix b/pkgs/servers/monitoring/lcdproc/default.nix
> @@ -39,11 +59,11 @@ stdenv.mkDerivation rec {
>        --replace server/drivers/ $out/lib/lcdproc/
>    '';
>  
> -  meta = with lib; {
> +  meta = with stdenv.lib; {

That won't work anymore.

```suggestion
  meta = with lib; {
```
