From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poweralertd: init at 0.1.0
Date: Fri, 27 Nov 2020 19:04:06 +0000
Message-ID: <105165.rc531735086@nixpkgs.nixlore.dev>
In-Reply-To: <105165.patch.df63ee8dcf39@nixpkgs.nixlore.dev>
References: <105165@nixpkgs.nixlore.dev> <105165.patch.df63ee8dcf39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105165#discussion_r531735086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/poweralertd/default.nix b/pkgs/tools/misc/poweralertd/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    scdoc
> +    systemd
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "UPower-powered power alerter";
> +    homepage = "https://git.sr.ht/~kennylevinsen/poweralertd";
> +    maintainers = with maintainers; [ thibautmarty ];

Please add yourself as a maintainer in separate commit with the message ``maintainers: add thibautmarty``.
