From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-tag-overlay: init at 1.0.0
Date: Sun, 11 Dec 2022 04:40:42 +0000
Message-ID: <205513.rc1045170987@nixpkgs.nixlore.dev>
In-Reply-To: <205513.rc1045126348@nixpkgs.nixlore.dev>
References: <205513@nixpkgs.nixlore.dev> <205513.rc1045126348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205513#discussion_r1045170987
X-GitHub-Login: edrex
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

Done, and I broken out the maintainer-list.nix change into a separate commit that's shared with #158529 as suggested by @urandom2.
