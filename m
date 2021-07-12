From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayr: init at 0.6.1
Date: Mon, 12 Jul 2021 01:11:50 +0000
Message-ID: <129902.rc667567063@nixpkgs.nixlore.dev>
In-Reply-To: <129902.patch.51dbc48b3bae@nixpkgs.nixlore.dev>
References: <129902@nixpkgs.nixlore.dev> <129902.patch.51dbc48b3bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129902#discussion_r667567063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swayr/default.nix b/pkgs/tools/wayland/swayr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~tsdh";
> +    repo = "swayr";
> +    rev = "v${version}";
> +    sha256 = "sha256:018qdpl1wabk88rnrlwa2nq5h88hhbh1sv33mcpvwipvhb9q8s90";
> +  };
> +
> +  cargoSha256 = "sha256:0m3cf7i703fkpdr2ap5r5qpwmpcfld745vfwvdf9ll3njmprhj6c";

```suggestion
    sha256 = "018qdpl1wabk88rnrlwa2nq5h88hhbh1sv33mcpvwipvhb9q8s90";
  };

  cargoSha256 = "0m3cf7i703fkpdr2ap5r5qpwmpcfld745vfwvdf9ll3njmprhj6c";
```
