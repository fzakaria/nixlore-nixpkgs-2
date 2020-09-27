From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mss: init at 6.0.0
Date: Sun, 27 Sep 2020 00:46:57 +0000
Message-ID: <98898.rc495511031@nixpkgs.nixlore.dev>
In-Reply-To: <98898.patch.3a1ffcdc1e38@nixpkgs.nixlore.dev>
References: <98898@nixpkgs.nixlore.dev> <98898.patch.3a1ffcdc1e38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98898#discussion_r495511031
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mss/default.nix b/pkgs/development/python-modules/mss/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rm mss/windows.py
> +  '';
> +
> +  # Skipping tests due to most relying on DISPLAY being set
> +  pythonImportsCheck = [ "mss" ];
> +
> +  meta = with lib; {
> +    description = "An ultra fast cross-platform multiple screenshots module in pure Python using ctypes.  ";

description should be concise.
```suggestion
    description = "Cross-platform multiple screenshots module in pure Python";
```
