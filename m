From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] greetd: init at 0.7.0
Date: Mon, 22 Mar 2021 00:34:56 +0000
Message-ID: <102242.rc598365565@nixpkgs.nixlore.dev>
In-Reply-To: <102242.patch.fdcb6d18dc13@nixpkgs.nixlore.dev>
References: <102242@nixpkgs.nixlore.dev> <102242.patch.fdcb6d18dc13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102242#discussion_r598365565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gtkgreet/default.nix b/pkgs/os-specific/linux/gtkgreet/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "ms+2FdtzzNlmlzNxFhu4cpX5H+5H+9ZOtZ0p8uVA3lo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    meson ninja

```suggestion
    meson
    ninja
```
