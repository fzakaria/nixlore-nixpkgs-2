From: "rodrgz" <rodrgz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-tag-overlay: init at 1.0.0
Date: Sat, 10 Dec 2022 19:13:02 +0000
Message-ID: <205513.rc1045126348@nixpkgs.nixlore.dev>
In-Reply-To: <205513.patch.aba66717cf63@nixpkgs.nixlore.dev>
References: <205513@nixpkgs.nixlore.dev> <205513.patch.aba66717cf63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205513#discussion_r1045126348
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/river-tag-overlay/default.nix b/pkgs/applications/misc/river-tag-overlay/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    "PREFIX="
> +  ];
> +
> +  meta = with lib; {
> +    description = "A pop-up showing tag status";
> +    homepage = "https://git.sr.ht/~leon_plickat/lswt";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.edrex ];

It seems that you need to add yourself to `maintainers-list.nix` file.
