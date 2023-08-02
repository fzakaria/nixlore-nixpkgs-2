From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: init at 0.3.7
Date: Wed, 02 Aug 2023 16:42:02 +0000
Message-ID: <246788.rc1282173309@nixpkgs.nixlore.dev>
In-Reply-To: <246788.patch.662712806f99@nixpkgs.nixlore.dev>
References: <246788@nixpkgs.nixlore.dev> <246788.patch.662712806f99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246788#discussion_r1282173309
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    python310Packages.pygobject3
> +    python310Packages.gst-python
> +  ];
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}");
> +  '';
> +

```suggestion

  # <insert here a justification why are you disabling check>
  doCheck = false;

```
