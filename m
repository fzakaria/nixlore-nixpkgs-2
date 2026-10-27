From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Tue, 27 Oct 2026 08:00:21 +0000
Message-ID: <575637.rc4386258963@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.41565e33a04e@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.41565e33a04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4386258963
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027080021.X6MbxDnOl0KWTiNHDBnOZDtr_GIvN3lmzkZDJKdqLOA@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-RwHjFImII99ZMNnD0hAK+DmJPnQgZIFcOShhj8wNa+E=";
> +  };
> +
> +  zigDeps = zig.fetchDeps {
> +    inherit (finalAttrs) src pname version;
> +    fetchAll = true;
> +    hash = "sha256-rOsFulT8MvLIB5UEySl2biLoyMxTUCVbWbIkz4pZ/go=";

```suggestion
    hash = "sha256-+FqBKmzOEqhPEykvMhNsuyKTKWc5/x19anbk5LNxokM=";
```
