From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veusz: init at 3.3.1
Date: Sun, 29 Nov 2020 03:21:47 +0000
Message-ID: <93897.rc532148531@nixpkgs.nixlore.dev>
In-Reply-To: <93897.patch.9943455f940b@nixpkgs.nixlore.dev>
References: <93897@nixpkgs.nixlore.dev> <93897.patch.9943455f940b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93897#discussion_r532148531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/veusz/default.nix b/pkgs/applications/graphics/veusz/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  # see https://github.com/veusz/veusz/blob/veusz-3.2.1/pyqtdistutils.py#L73
> +  setupPyBuildFlags = [
> +    "--sip-dir=${py.pyqt5}/share/sip"
> +    "--qt-include-dir=${qtbase.dev}/include"
> +  ];
> +
> +  propagatedBuildInputs = with py; [

```suggestion
  propagatedBuildInputs = with python3Packages; [
```
