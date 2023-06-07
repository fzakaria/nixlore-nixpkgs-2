From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Wed, 07 Jun 2023 05:24:41 +0000
Message-ID: <231229.rc1220867955@nixpkgs.nixlore.dev>
In-Reply-To: <231229.patch.dd695d2d3a9d@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.patch.dd695d2d3a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1220867955
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/frida-tools/default.nix b/pkgs/tools/security/frida-tools/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers (client tools)";
> +    homepage = "https://www.frida.re/";
> +    maintainers = with maintainers; [ s1341 ];
> +    license = licenses.wxWindows;
> +  };
> +}

```suggestion
  meta = {
    description = "Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers (client tools)";
    homepage = "https://www.frida.re/";
    maintainers = with lib.maintainers; [ s1341 ];
    license = lib.licenses.wxWindows;
  };
}
```
