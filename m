From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Sun, 04 Sep 2022 16:15:58 +0000
Message-ID: <184511.rc962338179@nixpkgs.nixlore.dev>
In-Reply-To: <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r962338179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +
> +    ln -s ${ffmpeg}/bin/ffmpeg $out/ffmpeg-1007/ffmpeg-linux
> +  '';
> +in
> +buildPythonPackage rec {
> +  pname = "playwright";
> +  version = "1.25.1";
> +  disabled = pythonOlder "3.7";

```suggestion
  format = "pyproject";
  disabled = pythonOlder "3.7";
```
