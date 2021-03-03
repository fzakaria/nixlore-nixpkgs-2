From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pothos: init at 0.7.1
Date: Wed, 03 Mar 2021 12:03:23 +0000
Message-ID: <114866.rc586360421@nixpkgs.nixlore.dev>
In-Reply-To: <114866.patch.62ea910ef363@nixpkgs.nixlore.dev>
References: <114866@nixpkgs.nixlore.dev> <114866.patch.62ea910ef363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114866#discussion_r586360421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/pothos/default.nix b/pkgs/applications/radio/pothos/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  dontWrapQtApps = true;
> +  preFixup = ''
> +    # PothosUtil does not need to be wrapped
> +    wrapQtApp "$out/bin/PothosFlow"
> +    wrapQtApp "$out/bin/spuce_fir_plot"
> +    wrapQtApp "$out/bin/spuce_iir_plot"
> +    wrapQtApp "$out/bin/spuce_other_plot"
> +    wrapQtApp "$out/bin/spuce_window_plot"

```suggestion
    wrapQtApp $out/bin/PothosFlow
    wrapQtApp $out/bin/spuce_fir_plot
    wrapQtApp $out/bin/spuce_iir_plot
    wrapQtApp $out/bin/spuce_other_plot
    wrapQtApp $out/bin/spuce_window_plot
```
