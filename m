From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackvoxel: init at 2.5
Date: Fri, 25 Aug 2023 17:38:21 +0000
Message-ID: <242445.rc1305958114@nixpkgs.nixlore.dev>
In-Reply-To: <242445.patch.2e47793acbf4@nixpkgs.nixlore.dev>
References: <242445@nixpkgs.nixlore.dev> <242445.patch.2e47793acbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242445#discussion_r1305958114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blackvoxel/default.nix b/pkgs/games/blackvoxel/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, imagemagick # for icon for desktop item
> +, glew110
> +, SDL
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "blackvoxel";
> +  version = "2.50";

```suggestion
  version = "2.5";
```
if the tag is without an extra 0 then we should reflect that
