From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 22:03:58 +0000
Message-ID: <105846.rc537133705@nixpkgs.nixlore.dev>
In-Reply-To: <105846.patch.d4ca97c4bf30@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev> <105846.patch.d4ca97c4bf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#discussion_r537133705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libirecovery/default.nix b/pkgs/development/libraries/libirecovery/default.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "1.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "libimobiledevice";
>      repo = pname;
> -    rev = "10a1f8dd11a11a0b8980fbf26f11e3ce74e7a923";
> -    sha256 = "1v5c9dbbkrsplj1zkcczzm0i31ar3wcx6fpxb0pi4dsgj8846aic";
> +    rev = "1.0.0";

```suggestion
    rev = version;
```
