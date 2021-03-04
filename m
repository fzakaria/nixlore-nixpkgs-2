From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juno-theme: init at 0.0.1
Date: Thu, 04 Mar 2021 02:29:18 +0000
Message-ID: <114437.rc586995822@nixpkgs.nixlore.dev>
In-Reply-To: <114437.rc583515708@nixpkgs.nixlore.dev>
References: <114437@nixpkgs.nixlore.dev> <114437.rc583515708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114437#discussion_r586995822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/juno/default.nix b/pkgs/data/themes/juno/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  sourceRoot = ".";
> +
> +  propagatedUserEnvPkgs = [ pkgs.gtk-engine-murrine ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/themes

``runHook preInstall`` runs preInstall phase which might be used in overlays or by build hooks.
