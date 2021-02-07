From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfuscate: init at unstable
Date: Sun, 07 Feb 2021 19:50:50 +0000
Message-ID: <112324.rc571678924@nixpkgs.nixlore.dev>
In-Reply-To: <112324.patch.2a5aeabfccc6@nixpkgs.nixlore.dev>
References: <112324@nixpkgs.nixlore.dev> <112324.patch.2a5aeabfccc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112324#discussion_r571678924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obfuscate/default.nix b/pkgs/applications/misc/obfuscate/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +, appstream-glib
> +, python3
> +, librsvg
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "obfuscate";
> +  version = "unstable"; # latest tag v0.0.2 is broken

```suggestion
  version = "unstable-XXXX-XX-XX"; # latest tag v0.0.2 is broken
```
