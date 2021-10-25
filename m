From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Mon, 25 Oct 2021 17:27:27 +0000
Message-ID: <142698.rc735813329@nixpkgs.nixlore.dev>
In-Reply-To: <142698.rc735152606@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.rc735152606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r735813329
X-GitHub-Login: lucasew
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

Found the issue here

It was my overlay messing up things :man_facepalming:
