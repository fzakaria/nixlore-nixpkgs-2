From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: 0.2.1 -> 0.6.6
Date: Sun, 06 Jun 2021 15:15:48 +0000
Message-ID: <125910.rc646146958@nixpkgs.nixlore.dev>
In-Reply-To: <125910.patch.ceab4362b243@nixpkgs.nixlore.dev>
References: <125910@nixpkgs.nixlore.dev> <125910.patch.ceab4362b243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125910#discussion_r646146958
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
> @@ -1,32 +1,29 @@
> [...]
> +    repo = "tools";
> +    rev = "v${version}";
> +    sha256 = "1vmg53vagh3m2q96n8jviwmm5gp7jm7iispp43v4wlf715qyn5v9";
>    };
>  
>    nativeBuildInputs = [ cmake pkg-config ];
> -  buildInputs = [ libevdev udev libyamlcpp ];
> +  buildInputs = [ libevdev udev libyamlcpp boost];

```suggestion
  buildInputs = [ libevdev udev libyamlcpp boost ];
```
