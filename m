From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Thu, 11 Aug 2022 18:46:48 +0000
Message-ID: <185858.rc943817702@nixpkgs.nixlore.dev>
In-Reply-To: <185858.patch.28b3bd0395a5@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.patch.28b3bd0395a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r943817702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +    # Soundux hard-codes icon paths.
> +    substituteInPlace src/ui/impl/webview/webview.cpp \
> +      --replace "/usr/share/pixmaps/soundux.png" "$out/share/pixmaps/soundux.png"
> +  '';
> +
> +  # We need to append /opt to our CMAKE_INSTALL_PREFIX, so we tell Nix not to
> +  # add the argument for us.

```suggestion
  # We need to append /opt to our CMAKE_INSTALL_PREFIX
```
