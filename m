From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianoteq.{stage-trial,standard-trial,stage-6,stage-7}: init at 7.3.0
Date: Wed, 30 Jun 2021 21:43:09 +0000
Message-ID: <91254.rc661831150@nixpkgs.nixlore.dev>
In-Reply-To: <91254.patch.3fbc8ee27308@nixpkgs.nixlore.dev>
References: <91254@nixpkgs.nixlore.dev> <91254.patch.3fbc8ee27308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91254#discussion_r661831150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +        makeWrapper
> +      ];
> +
> +      buildInputs = [
> +        stdenv.cc.cc.lib
> +        xorg.libX11      # libX11.so.6
> +        xorg.libXext     # libXext.so.6
> +        alsaLib          # libasound.so.2

```suggestion
        alsa-lib # libasound.so.2
```
