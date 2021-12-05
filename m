From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 05 Dec 2021 14:44:29 +0000
Message-ID: <142698.rc762572059@nixpkgs.nixlore.dev>
In-Reply-To: <142698.rc762571436@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.rc762571436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762572059
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mouseinfo/default.nix b/pkgs/development/python-modules/mouseinfo/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +  # Mouseinfo requires a X server running to import succesfully
> +  # pythonImportsCheck = [ "mouseinfo" ];
> +
> +  propagatedBuildInputs = [
> +    pyperclip

Context: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762571281
