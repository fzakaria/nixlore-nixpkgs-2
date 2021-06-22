From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvls: init at 0.14.3
Date: Tue, 22 Jun 2021 00:07:17 +0000
Message-ID: <127703.rc655785077@nixpkgs.nixlore.dev>
In-Reply-To: <127703.patch.2cb45690a232@nixpkgs.nixlore.dev>
References: <127703@nixpkgs.nixlore.dev> <127703.patch.2cb45690a232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127703#discussion_r655785077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gvls/default.nix b/pkgs/development/tools/gvls/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sha256 = "1brz3dxdjfww1b8npzrpzanndmy835w6fvkfydjbqz1h89myv73a";
> +  };
> +
> +  nativeBuildInputs = [
> +    gobject-introspection
> +    meson
> +    ninja
> +    pkgconfig

```suggestion
    pkg-config
```
