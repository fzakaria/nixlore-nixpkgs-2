From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: 0.9.0 -> 0.10.0
Date: Fri, 09 Jul 2021 22:52:50 +0000
Message-ID: <129318.rc667245441@nixpkgs.nixlore.dev>
In-Reply-To: <129318.patch.ab94e3d20018@nixpkgs.nixlore.dev>
References: <129318@nixpkgs.nixlore.dev> <129318.patch.ab94e3d20018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129318#discussion_r667245441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/usbredir/default.nix b/pkgs/development/libraries/usbredir/default.nix
> @@ -1,26 +1,52 @@
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> -  propagatedBuildInputs = [ libusb1 ];
> +  propagatedBuildInputs = [
> +    libusb1
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +

```suggestion
```
