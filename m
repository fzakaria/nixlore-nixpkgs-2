From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] elastic: init at 0.1.3
Date: Sun, 16 Apr 2023 16:00:17 +0000
Message-ID: <226428.rc1167968838@nixpkgs.nixlore.dev>
In-Reply-To: <226428.patch.b14674d3efb1@nixpkgs.nixlore.dev>
References: <226428@nixpkgs.nixlore.dev> <226428.patch.b14674d3efb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226428#discussion_r1167968838
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elastic/default.nix b/pkgs/applications/misc/elastic/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    template-glib
> +  ];
> +
> +  meta = with lib; {
> +    description = "Design spring animations";
> +    homepage = "https://gitlab.gnome.org/World/elastic/";
> +    mainProgram = "app.drey.Elastic";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
