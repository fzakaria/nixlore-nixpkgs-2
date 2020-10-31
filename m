From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mat2: init at 0.11.0
Date: Sat, 31 Oct 2020 14:27:43 +0000
Message-ID: <90160.rc515502435@nixpkgs.nixlore.dev>
In-Reply-To: <90160.patch.dac5c7b152e0@nixpkgs.nixlore.dev>
References: <90160@nixpkgs.nixlore.dev> <90160.patch.dac5c7b152e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90160#discussion_r515502435
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    poppler_gi
> +    gdk-pixbuf
> +  ];
> +
> +  meta = with lib; {
> +    description = "metadata removal tool supporting a wide range of commonly used file formats";
> +    homepage = "https://0xacab.org/jvoisin/mat2";
> +    license = licenses.gpl3;

The gpl license variants without the `Plus` or `Only` suffix are deprecated, because they do not specify the license well enough. Use `Plus` if the project has "or later" sections in the actual source code files (not the license). Otherwise, use the `Only` suffix.
 
See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
