From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oversteer: init at 0.7.2
Date: Sat, 21 Jan 2023 16:52:42 +0000
Message-ID: <211423.rc1083310371@nixpkgs.nixlore.dev>
In-Reply-To: <211423.patch.6813f200b937@nixpkgs.nixlore.dev>
References: <211423@nixpkgs.nixlore.dev> <211423.patch.6813f200b937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211423#discussion_r1083310371
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oversteer/default.nix b/pkgs/applications/misc/oversteer/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +      pyudev
> +      pyxdg
> +      evdev
> +      matplotlib
> +      scipy
> +      gtk3
> +      pygobject3
> +    ]));

```suggestion
  python = python3.withPackages (p:
    with p; [
      pygobject3
      pyudev
      pyxdg
      evdev
      matplotlib
      scipy
      gtk3
      pygobject3
    ]);
```
