From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 24 Oct 2021 18:16:32 +0000
Message-ID: <142698.rc735152606@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.29990fb83db4@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.29990fb83db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r735152606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pyautogui";
> +  version = "0.9.53";
> +
> +  src = fetchPypi {
> +    pname = "PyAutoGUI";
> +    inherit version;
> +    sha256 = "43afde30e0b64e63a46f2fd77e85c41fd51182a4a3413d9edfaf9ffaa26efb74";

```suggestion
    sha256 = "sha256-0x3o9xIhjZC+f8mAkfzhoSo+kZbgyBTrmv1zuy7JcDU=";
```

and the following error:

```
ERROR: Could not find a version that satisfies the requirement mouseinfo (from pyautogui) (from versions: none)
ERROR: No matching distribution found for mouseinfo
```
