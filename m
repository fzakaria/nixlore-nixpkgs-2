From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 1password-gui: 8.0.34 - 8.1.1
Date: Thu, 15 Jul 2021 17:08:44 +0000
Message-ID: <130270.rc670658260@nixpkgs.nixlore.dev>
In-Reply-To: <130270.patch.e11d71055a8a@nixpkgs.nixlore.dev>
References: <130270@nixpkgs.nixlore.dev> <130270.patch.e11d71055a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130270#discussion_r670658260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -28,15 +28,19 @@
> [...]
> +, ver ? "8.1.1"
> +, hash ? "0y39sfhj9xrgprh01i9apzfkqzm6pdhjc8x59x5p5djjjvxbcwmy"
> +, channel ? "stable"
>  }:
>  stdenv.mkDerivation rec {
>    pname = "1password";
> -  version = "8.0.34";
> +  version = ver;

```suggestion
  version = "8.1.1";
```
