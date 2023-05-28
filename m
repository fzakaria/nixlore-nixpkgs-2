From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Sun, 28 May 2023 05:18:28 +0000
Message-ID: <231229.rc1208332903@nixpkgs.nixlore.dev>
In-Reply-To: <231229.rc1202158875@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.rc1202158875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1208332903
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  pythonImportsCheck = [ "frida" ];
> +
> +  passthru = { devkit = devkit; };
> +
> +  meta = with lib; {
> +    description =
> +      "Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers (Python bindings)";

Fixed.
