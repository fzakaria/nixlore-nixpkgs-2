From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 22:04:27 +0000
Message-ID: <105846.rc537133782@nixpkgs.nixlore.dev>
In-Reply-To: <105846.patch.f813e9382c59@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev> <105846.patch.f813e9382c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#discussion_r537133782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ideviceinstaller/default.nix b/pkgs/tools/misc/ideviceinstaller/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "libimobiledevice";
>      repo = pname;
> -    rev = "f14def7cd9303a0fe622732fae9830ae702fdd7c";
> -    sha256 = "1biwhbldvgdhn8ygp7w79ca0rivzdjpykr76pyhy7r2fa56mrwq8";
> +    rev = "1.1.1";

```suggestion
    rev = version;
```
