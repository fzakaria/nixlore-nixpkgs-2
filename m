From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutty: init at 0.14
Date: Sun, 01 Oct 2023 19:23:23 +0000
Message-ID: <257156.rc1342177717@nixpkgs.nixlore.dev>
In-Reply-To: <257156.r1651950557@nixpkgs.nixlore.dev>
References: <257156@nixpkgs.nixlore.dev> <257156.r1651950557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257156#discussion_r1342177717
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/zutty/default.nix b/pkgs/applications/terminal-emulators/zutty/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config wafHook python3 ];
> +  buildInputs = [ freetype libXmu glew-egl ];
> +
> +  meta = {
> +    homepage = "https://tomscii.sig7.se/zutty/";
> +    description = "X terminal emulator rendering through OpenGL ES Compute Shaders";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
