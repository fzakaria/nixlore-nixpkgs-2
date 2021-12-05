From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 05 Dec 2021 12:49:46 +0000
Message-ID: <142698.rc762557810@nixpkgs.nixlore.dev>
In-Reply-To: <142698.rc762510243@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.rc762510243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762557810
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mouseinfo/default.nix b/pkgs/development/python-modules/mouseinfo/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "sha256-UTaHTJE0xFihN9r+DY/WhekZ7S/CXtMFbqAayzexRxk=";
> +  };
> +
> +  patches = [
> +    ./fix-xlib-version.patch
> +  ];
> +
> +  doCheck = false;

It requires a X server running to work and it's a no-op that practically only imports the module https://github.com/asweigart/mouseinfo/blob/27d4059a20180344bbfaed4b679f193d44c9f366/tests/test_mouseinfo.py#L6
