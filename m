From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netclient: init at 0.21.0
Date: Tue, 18 Jul 2023 21:46:33 +0000
Message-ID: <244197.rc1267334039@nixpkgs.nixlore.dev>
In-Reply-To: <244197.r1535942037@nixpkgs.nixlore.dev>
References: <244197@nixpkgs.nixlore.dev> <244197.r1535942037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244197#discussion_r1267334039
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netclient/default.nix b/pkgs/applications/networking/netclient/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = [
> +    libglvnd
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXi
> +    xorg.libXinerama
> +    xorg.libXrandr

```suggestion
    libX11
    libXcursor
    libXi
    libXinerama
    libXrandr
```
