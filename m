From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 05 Dec 2021 04:48:12 +0000
Message-ID: <142698.rc762510123@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.11db3d404a4e@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.11db3d404a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762510123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrect/default.nix b/pkgs/development/python-modules/pyrect/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-Oy+nNTzjKhGqawoVSVlo0qdjQjyJR64ki5LAN9704gI=";
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "PyRect is a simple module with a Rect class for Pygame-like rectangular areas.";

```suggestion
    description = "Simple module with a Rect class for Pygame-like rectangular areas";
```
