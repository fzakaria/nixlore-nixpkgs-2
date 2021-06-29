From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: init at 0.3.2
Date: Tue, 29 Jun 2021 16:31:50 +0000
Message-ID: <127163.rc660783846@nixpkgs.nixlore.dev>
In-Reply-To: <127163.rc659349093@nixpkgs.nixlore.dev>
References: <127163@nixpkgs.nixlore.dev> <127163.rc659349093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127163#discussion_r660783846
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-panel/default.nix b/pkgs/applications/misc/nwg-panel/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix XDG_DATA_DIRS : "$out/share"
> +    )
> +    makeWrapperArgs+=(
> +      "''${gappsWrapperArgs[@]}"

Is `gappsWrapperArgs` picking up `makeWrapperArgs` args?
