From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molotov: init at 4.2.2
Date: Sat, 11 Jul 2020 19:38:44 +0000
Message-ID: <92884.rc453227476@nixpkgs.nixlore.dev>
In-Reply-To: <92884.r446824326@nixpkgs.nixlore.dev>
References: <92884@nixpkgs.nixlore.dev> <92884.r446824326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92884#discussion_r453227476
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/molotov/default.nix b/pkgs/applications/molotov/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +appimageTools.wrapType2 {
> +  name = "molotov";
> +  src = fetchurl {
> +    url = "http://desktop-auto-upgrade.molotov.tv/linux/${version}/molotov.AppImage";
> +    sha256 = "00p8srf4yswbihlsi3s7kfkav02h902yvrq99wys11is63n01x8z";
> +  };
> +  extraPkgs = pkgs: with pkgs; [];
> +  meta = with pkgs.stdenv.lib; {

```suggestion
  meta = with lib; {
```
