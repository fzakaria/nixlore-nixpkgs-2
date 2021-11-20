From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.gpxpy:_1.4.2_=E2=86=92_1.5.0?=
Date: Sat, 20 Nov 2021 22:23:56 +0000
Message-ID: <146793.rc753721147@nixpkgs.nixlore.dev>
In-Reply-To: <146793.patch.5bf8530e4bb7@nixpkgs.nixlore.dev>
References: <146793@nixpkgs.nixlore.dev> <146793.patch.5bf8530e4bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146793#discussion_r753721147
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpxpy/default.nix b/pkgs/development/python-modules/gpxpy/default.nix
> @@ -2,14 +2,14 @@
>  
>  buildPythonPackage rec {
>    pname = "gpxpy";
> -  version = "1.4.2";
> +  version = "1.5.0";
>    disabled = !isPy3k;

```suggestion
  disabled = pythonOlder "3.6";
```

see https://github.com/tkrajina/gpxpy/blob/dev/setup.py#L40
