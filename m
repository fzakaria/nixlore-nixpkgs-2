From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 24 Oct 2021 12:16:18 +0000
Message-ID: <142698.rc735110092@nixpkgs.nixlore.dev>
In-Reply-To: <142698.rc735046416@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.rc735046416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r735110092
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  disabled = isPyPy;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "43afde30e0b64e63a46f2fd77e85c41fd51182a4a3413d9edfaf9ffaa26efb74";
> +  };
> +
> +  buildInputs = [ ];

I've waiting to merge #142702 to test with ofborg

It was a lot weird that it worked on the first try, probably I will need to specify which extra packages the system would need.
