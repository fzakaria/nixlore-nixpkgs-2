From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Wed, 17 May 2023 04:45:29 +0000
Message-ID: <231229.rc1195924785@nixpkgs.nixlore.dev>
In-Reply-To: <231229.rc1195071790@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.rc1195071790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1195924785
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +    pythonImportsCheck = ["frida"];
> +
> +    meta = with lib; {
> +      description = "Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers (Python bindings)";
> +      homepage = "https://www.frida.re";
> +      license = licenses.wxWindows;
> +      maintainers = with maintainers; [s1341];

Alejandra and nix-fmt result in different formattings. Apologies.
