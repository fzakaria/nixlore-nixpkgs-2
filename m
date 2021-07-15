From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 1password-gui: 8.0.34 - 8.1.1
Date: Thu, 15 Jul 2021 17:10:21 +0000
Message-ID: <130270.rc670659401@nixpkgs.nixlore.dev>
In-Reply-To: <130270.patch.e11d71055a8a@nixpkgs.nixlore.dev>
References: <130270@nixpkgs.nixlore.dev> <130270.patch.e11d71055a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130270#discussion_r670659401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -28,15 +28,19 @@
> [...]
>    pname = "1password";
> -  version = "8.0.34";
> +  version = ver;
>  
>    src = fetchurl {
> -    url = "https://downloads.1password.com/linux/tar/stable/x86_64/1password-${version}.x64.tar.gz";
> -    sha256 = "0mp119v5vgsva7pnxpsbq4xhh4vbhwv7ga9b5b7f6slx3biy1wmh";
> +    url = "https://downloads.1password.com/linux/tar/${channel}/x86_64/1password-${version}.x64.tar.gz";

```suggestion
    url = "https://downloads.1password.com/linux/tar/stable/x86_64/1password-${version}.x64.tar.gz";
```
