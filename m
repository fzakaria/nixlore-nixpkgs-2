From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glslls: init at 0.4.1
Date: Sat, 05 Aug 2023 11:14:27 +0000
Message-ID: <247286.rc1285023329@nixpkgs.nixlore.dev>
In-Reply-To: <247286.patch.7592e571ddc8@nixpkgs.nixlore.dev>
References: <247286@nixpkgs.nixlore.dev> <247286.patch.7592e571ddc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247286#discussion_r1285023329
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/glslls/default.nix b/pkgs/development/tools/language-servers/glslls/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A language server implementation for GLSL";
> +    homepage = "https://github.com/svenstaro/glsl-language-server";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ declan ];
> +  };

```suggestion
  meta = {
    description = "A language server implementation for GLSL";
    homepage = "https://github.com/svenstaro/glsl-language-server";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ declan ];
    platforms = lib.platforms.linux;
  };
```
