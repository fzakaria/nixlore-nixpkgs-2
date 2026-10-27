From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Tue, 27 Oct 2026 07:58:13 +0000
Message-ID: <575637.rc4386246873@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.41565e33a04e@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.41565e33a04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4386246873
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027075813.6wHEg-hkXBQT20CBHixsejAUPgz3z_GOZajXPQgkuWY@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  postConfigure = ''
> +    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
> +  '';
> +
> +  nativeBuildInputs = [
> +    zig
> +    pkg-config
> +    wayland-scanner

```suggestion
    pkg-config
    zig
```
