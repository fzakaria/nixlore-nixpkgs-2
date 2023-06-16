From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-tuna: init at 1.9.6
Date: Fri, 16 Jun 2023 20:37:21 +0000
Message-ID: <237813.rc1232755407@nixpkgs.nixlore.dev>
In-Reply-To: <237813.patch.35881fdd9de7@nixpkgs.nixlore.dev>
References: <237813@nixpkgs.nixlore.dev> <237813.patch.35881fdd9de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237813#discussion_r1232755407
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ cmake qtbase ];
> +  buildInputs = [ obs-studio zlib curl taglib dbus pkg-config wrapQtAppsHook ];
> +
> +  src = fetchFromGitHub {
> +    owner = "univrsal";
> +    repo = "tuna";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-+AgRaivvYhogX4CLGK2ylvE8tQoauC/UMvXK6W0Tvog=";

```suggestion
    hash = "sha256-+AgRaivvYhogX4CLGK2ylvE8tQoauC/UMvXK6W0Tvog=";
```
