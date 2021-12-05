From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 05 Dec 2021 12:50:04 +0000
Message-ID: <142698.rc762557861@nixpkgs.nixlore.dev>
In-Reply-To: <142698.rc762510214@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.rc762510214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762557861
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  # This package requires access to a X server for the import success
> +  # You can test in a local nixpkgs tree by using:
> +  # NIX_PATH=nixpkgs=$(pwd) nix-shell --run 'python3 -c "import pyautogui"' -p python3Packages.pyautogui python3
> +  doCheck = false;
> +
> +  patches = [
> +    # https://github.com/asweigart/pyautogui/issues/598
> +    ./fixes.patch

I've renamed to a better name
