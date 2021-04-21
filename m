From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:11:19 +0000
Message-ID: <120009.rc617114040@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.edfa1203608d@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.edfa1203608d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617114040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extractcode/7z.nix b/pkgs/development/python-modules/extractcode/7z.nix
> @@ -0,0 +1,36 @@
> [...]
> +    cd builtins/extractcode_7z-linux
> +  '';
> +
> +  preBuild = ''
> +    pushd src/extractcode_7z/bin
> +
> +    cp ${pkgs.p7zip}/bin/7z 7z
> +    cp ${pkgs.p7zip}/lib/p7zip/7z.so 7z.so

```suggestion
    cp ${p7zip}/bin/7z 7z
    cp ${p7zip}/lib/p7zip/7z.so 7z.so
```
