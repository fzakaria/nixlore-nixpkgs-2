From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyavm: 0.9.4 -> 0.9.5
Date: Thu, 15 Jul 2021 19:26:21 +0000
Message-ID: <130230.rc670747108@nixpkgs.nixlore.dev>
In-Reply-To: <130230.patch.d9697e901fab@nixpkgs.nixlore.dev>
References: <130230@nixpkgs.nixlore.dev> <130230.patch.d9697e901fab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130230#discussion_r670747108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyavm/default.nix b/pkgs/development/python-modules/pyavm/default.nix
> @@ -1,37 +1,43 @@
> [...]
>      substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
>    '';
>  
> +  pythonImportsCheck = [ "pyavm" ];
> +
>    meta = with lib; {
>      description = "Simple pure-python AVM meta-data handling";
>      homepage = "http://astrofrog.github.io/pyavm/";

```suggestion
    homepage = "https://astrofrog.github.io/pyavm/";
```
