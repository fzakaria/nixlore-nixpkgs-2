From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cxxfilt: init at 0.2.2
Date: Mon, 12 Apr 2021 18:06:33 +0000
Message-ID: <119239.rc611846110@nixpkgs.nixlore.dev>
In-Reply-To: <119239.patch.ef26d779a191@nixpkgs.nixlore.dev>
References: <119239@nixpkgs.nixlore.dev> <119239.patch.ef26d779a191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119239#discussion_r611846110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cxxfilt/default.nix b/pkgs/development/python-modules/cxxfilt/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Demangling C++ symbols in Python / interface to abi::__cxa_demangle";
> +    homepage = "https://github.com/afq984/python-cxxfilt";
> +    maintainers = with maintainers; [ jb55 ];
> +    license = licenses.bsd2;
> +    platforms = platforms.all;

```suggestion
```

Set by buildPythonPackage to the correct subset of all.
