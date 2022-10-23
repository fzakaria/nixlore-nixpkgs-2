From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: init at 4.0-beta3
Date: Sun, 23 Oct 2022 14:58:31 +0000
Message-ID: <196881.rc1002723783@nixpkgs.nixlore.dev>
In-Reply-To: <196881@nixpkgs.nixlore.dev>
References: <196881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196881#discussion_r1002723783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot_4/default.nix b/pkgs/development/tools/godot_4/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    #
> +    # Install manual
> +    #
> +    installManPage misc/dist/linux/godot.6
> +
> +    #
> +    # Install shortcut
> +    #

```suggestion
    mkdir -p "$out/bin"
    cp bin/godot.* $out/bin/godot
    installManPage misc/dist/linux/godot.6
```
