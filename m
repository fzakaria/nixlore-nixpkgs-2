From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkradiant: init at 1.5-2022-07-31
Date: Fri, 02 Sep 2022 09:13:44 +0000
Message-ID: <189287.rc961469223@nixpkgs.nixlore.dev>
In-Reply-To: <189287.patch.024010b18d0f@nixpkgs.nixlore.dev>
References: <189287@nixpkgs.nixlore.dev> <189287.patch.024010b18d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189287#discussion_r961469223
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gtkradiant/default.nix b/pkgs/applications/misc/gtkradiant/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/{bin,lib}
> +    cp -ar install $out/lib/gtkradiant
> +
> +    ln -s ../lib/gtkradiant/radiant.bin $out/bin/gtkradiant
> +    ln -s ../lib/gtkradiant/{q3map2,q3map2_urt,q3data} $out/bin/
> +
> +    copyDesktopItems

```suggestion
```
That's post install hook.
