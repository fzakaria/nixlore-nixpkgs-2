From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbibtex: init at 0.9.2
Date: Sun, 07 Feb 2021 16:11:03 +0000
Message-ID: <112296.rc571640323@nixpkgs.nixlore.dev>
In-Reply-To: <112296.patch.1f4115625bf6@nixpkgs.nixlore.dev>
References: <112296@nixpkgs.nixlore.dev> <112296.patch.1f4115625bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112296#discussion_r571640323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kbibtex/default.nix b/pkgs/applications/office/kbibtex/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    "--prefix" "PATH" ":" "${lib.makeBinPath [ bibutils ]}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Bibliography editor for KDE";
> +    homepage = "https://userbase.kde.org/KBibTeX";
> +    changelog = "https://invent.kde.org/office/kbibtex/-/raw/v${version}/ChangeLog";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
