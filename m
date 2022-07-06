From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: init at 1.17.0
Date: Wed, 06 Jul 2022 14:14:08 +0000
Message-ID: <170464.rc914892973@nixpkgs.nixlore.dev>
In-Reply-To: <170464.patch.1b1684c21f0b@nixpkgs.nixlore.dev>
References: <170464@nixpkgs.nixlore.dev> <170464.patch.1b1684c21f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170464#discussion_r914892973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    # copy icon
> +    install -Dm644 resources/images/logo.png $out/share/icons/hicolor/256x256/apps/open-stage-control.png
> +    install -Dm644 resources/images/logo.svg $out/share/icons/hicolor/scalable/apps/open-stage-control.svg
> +
> +    # wrap electron and include python-rtmidi
> +    makeWrapper '${electron}/bin/electron' $out/bin/open-stage-control \
> +      --argv0 $out/bin/open-stage-control \

```suggestion
```
This should already be done
