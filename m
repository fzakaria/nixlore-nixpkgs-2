From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Mon, 02 Nov 2020 20:51:58 +0000
Message-ID: <101796.rc516246943@nixpkgs.nixlore.dev>
In-Reply-To: <101796.patch.99d0610e03f0@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.patch.99d0610e03f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r516246943
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gfm/default.nix b/pkgs/applications/science/math/gfm/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    name = "remove-broken-kde-support.patch";
> +    url = "https://aur.archlinux.org/cgit/aur.git/plain/remove-broken-kde-support.patch?h=gfm";
> +    sha256 = "03yc8s2avicmv04f2ygg3r3q8l7kpsc94mhp6clp584kmjpjqag5";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig

```suggestion
    pkg-config
```
