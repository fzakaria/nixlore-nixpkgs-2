From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Tue, 16 May 2023 12:13:37 +0000
Message-ID: <231229.rc1195071959@nixpkgs.nixlore.dev>
In-Reply-To: <231229.patch.d5994dc91c22@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.patch.d5994dc91c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1195071959
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pythonImportsCheck = ["frida"];
> +
> +    meta = with lib; {
> +      description = "Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers (Python bindings)";
> +      homepage = "https://www.frida.re";
> +      license = licenses.wxWindows;
> +      maintainers = with maintainers; [s1341];
> +      platforms = ["x86_64-linux"];

```suggestion
      platforms = [ "x86_64-linux" ];
```
