From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app2: init at 2.1.2
Date: Thu, 13 Jul 2023 14:37:25 +0000
Message-ID: <243049.rc1262659090@nixpkgs.nixlore.dev>
In-Reply-To: <243049.patch.246013fb2537@nixpkgs.nixlore.dev>
References: <243049@nixpkgs.nixlore.dev> <243049.patch.246013fb2537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243049#discussion_r1262659090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pyqt5
> +    pyqt5-stubs
> +    qt-material
> +  ];
> +
> +  preFixup = ''
> +    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    wrapQtApp "$out/bin/nitrokeyapp"

Is this double wrapping?
