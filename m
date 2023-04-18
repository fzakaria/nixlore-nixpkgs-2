From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Tue, 18 Apr 2023 15:50:33 +0000
Message-ID: <195473.rc1170243450@nixpkgs.nixlore.dev>
In-Reply-To: <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1170243450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/darwin.nix b/pkgs/applications/audio/spotify/darwin.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchurl
> +, undmg
> +, lib
> +}:
> +
> +stdenv.mkDerivation {
> +  inherit pname;
> +

```suggestion
```
