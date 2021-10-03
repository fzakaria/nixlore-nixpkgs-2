From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added Kodi elementum plugin(binary)
Date: Sun, 03 Oct 2021 15:55:01 +0000
Message-ID: <140386.rc720848344@nixpkgs.nixlore.dev>
In-Reply-To: <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev> <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386#discussion_r720848344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/elementum/default.nix b/pkgs/applications/video/kodi-packages/elementum/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +in
> +buildKodiAddon rec {
> +  pname = "elementum";
> +  namespace = "plugin.video.elementum";
> +  version = "0.1.83";
> +
> +  src = pkgs.fetchurl {

```suggestion
  src = fetchurl {
```
