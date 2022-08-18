From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xdg/xdg-open: init
Date: Thu, 18 Aug 2022 15:00:04 +0000
Message-ID: <187293.rc949254270@nixpkgs.nixlore.dev>
In-Reply-To: <187293.patch.41ef90f014dc@nixpkgs.nixlore.dev>
References: <187293@nixpkgs.nixlore.dev> <187293.patch.41ef90f014dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187293#discussion_r949254270
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-open-with-portal/default.nix b/pkgs/tools/X11/xdg-open-with-portal/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    ${glib}/bin/gdbus call --session \
> +      --dest org.freedesktop.portal.Desktop \
> +      --object-path /org/freedesktop/portal/desktop \
> +      --method org.freedesktop.portal.OpenURI.OpenURI \
> +      --timeout 5 \
> +      "" "$targetFile" {}
> +  fi
> +''

- [ ] FIXME: needs meta added
