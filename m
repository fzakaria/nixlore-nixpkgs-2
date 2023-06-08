From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Thu, 08 Jun 2023 11:53:37 +0000
Message-ID: <231229.rc1222934520@nixpkgs.nixlore.dev>
In-Reply-To: <231229.rc1220867955@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.rc1220867955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1222934520
X-GitHub-Login: s1341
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

fixed.
