From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frida-tools: init at 12.1.2
Date: Wed, 07 Jun 2023 08:01:04 +0000
Message-ID: <231229.rc1221104153@nixpkgs.nixlore.dev>
In-Reply-To: <231229.rc1220866927@nixpkgs.nixlore.dev>
References: <231229@nixpkgs.nixlore.dev> <231229.rc1220866927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231229#discussion_r1221104153
X-GitHub-Login: alyssais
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

We're far from consensus on this.  I don't think it's fair to force contributors to adopt one style or the other when both are still commonly used and advocated for.
