From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 24 Oct 2021 14:42:55 +0000
Message-ID: <142698.rc735128857@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.29990fb83db4@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.29990fb83db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r735128857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "PyAutoGUI";
> +  version = "0.9.53";
> +  disabled = isPyPy;
> +
> +  src = fetchPypi {
> +    inherit pname version;

```suggestion
  pname = "pyautogui";
  version = "0.9.53";
  disabled = isPyPy;

  src = fetchPypi {
    pname = "PyAutoGUI";
    inherit version;
```
