From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprshade: init v0.9.3
Date: Sun, 03 Sep 2023 00:04:41 +0000
Message-ID: <252822.rc1314038630@nixpkgs.nixlore.dev>
In-Reply-To: <252822.patch.cb3762e61b42@nixpkgs.nixlore.dev>
References: <252822@nixpkgs.nixlore.dev> <252822.patch.cb3762e61b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252822#discussion_r1314038630
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [ pdm pdm-backend more-itertools click ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/loqusion/hyprshade";
> +    description = "Hyprland shade configuration tool";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ willswats ];
> +  };

```suggestion
    platforms = platforms.linux;
  };
```

Because Ofborg says it does not run in Apple machines.
