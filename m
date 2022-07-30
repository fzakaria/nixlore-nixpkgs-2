From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: init at 3.11.33-jupiter-3.3-2
Date: Sat, 30 Jul 2022 16:14:35 +0000
Message-ID: <181788.rc933853795@nixpkgs.nixlore.dev>
In-Reply-To: <181788.patch.a3f954f99146@nixpkgs.nixlore.dev>
References: <181788@nixpkgs.nixlore.dev> <181788.patch.a3f954f99146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181788#discussion_r933853795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +}:
> +let
> +  pname = "gamescope";
> +  version = "3.11.33-beta1";
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;
> +  src = fetchFromGitHub {

```suggestion
  inherit pname version;

  src = fetchFromGitHub {
```
