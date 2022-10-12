From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Wed, 12 Oct 2022 08:32:32 +0000
Message-ID: <193920.rc993154948@nixpkgs.nixlore.dev>
In-Reply-To: <193920.patch.5a982f0a8cfa@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.patch.5a982f0a8cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r993154948
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  dontUnpack = true;
> +
> +  icon = fetchurl {
> +    url = "https://aur.archlinux.org/cgit/aur.git/plain/craft_table.png?h=hmcl-bin";
> +    sha256 = "sha256-KYmhtTAbjHua/a5Wlsak5SRq+i1PHz09rVwZLwNqm0w";
> +  };
> +
> +  buildInputs = [ (lib.getLib dconf) glib ];

(Question) Is `(lib.getLib dconf)` still required with wrapGAppsHook added?
