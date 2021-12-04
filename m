From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sat, 04 Dec 2021 10:22:10 +0000
Message-ID: <142698.rc762410789@nixpkgs.nixlore.dev>
In-Reply-To: <142698.rc762377326@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.rc762377326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762410789
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/fixes.patch b/pkgs/development/python-modules/pyautogui/fixes.patch
> @@ -0,0 +1,30 @@
> [...]
> + 
> +     @raisePyAutoGUIImageNotFoundException
> +     def locateOnWindow(*args, **kwargs):
> +-        return pyscreeze.locateOnWindow(*args, **kwargs)
> ++        return pyscreeze.locateOnScreen(*args, **kwargs)
> + 
> +-    locateOnWindow.__doc__ = pyscreeze.locateOnWindow.__doc__
> ++    locateOnWindow.__doc__ = pyscreeze.locateOnScreen.__doc__

Someone already did this but got no merge and now it is stale

https://github.com/asweigart/mouseinfo/pull/7

https://github.com/asweigart/pyautogui/pull/503
