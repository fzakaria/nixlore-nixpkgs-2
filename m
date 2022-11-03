From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklock: init at 2.0.1
Date: Thu, 03 Nov 2022 10:54:00 +0000
Message-ID: <186055.rc1012749317@nixpkgs.nixlore.dev>
In-Reply-To: <186055.patch.edc3ece6df8f@nixpkgs.nixlore.dev>
References: <186055@nixpkgs.nixlore.dev> <186055.patch.edc3ece6df8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186055#discussion_r1012749317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/gtklock/default.nix b/pkgs/tools/wayland/gtklock/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    sha256 = "0m5z863ihaxy4460c06m3g1y01ivgj4hadq302pcfdmh2ipqcf1v";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    scdoc
> +    pkg-config

```suggestion
    pkg-config
    wayland-scanner
```
