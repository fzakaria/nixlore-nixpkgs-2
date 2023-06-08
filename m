From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Thu, 08 Jun 2023 16:07:53 +0000
Message-ID: <231229.rc1223267321@nixpkgs.nixlore.dev>
In-Reply-To: <231229.rc1220866927@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.rc1220866927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1223267321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = with lib; {
> +    description = "Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers (Python bindings)";
> +    homepage = "https://www.frida.re";
> +    license = licenses.wxWindows;
> +    maintainers = with maintainers; [ s1341 ];
> +    platforms = [ "x86_64-linux" ];
> +  };
> +}

with lib in meta is totally fine and a no brainer.
