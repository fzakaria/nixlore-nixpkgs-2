From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Fri, 24 Jun 2022 06:08:15 +0000
Message-ID: <178557.rc905745307@nixpkgs.nixlore.dev>
In-Reply-To: <178557.rc905720124@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev> <178557.rc905720124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#discussion_r905745307
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24622,7 +24622,8 @@ with pkgs;
>      inherit (libsForQt5.kdeFrameworks) breeze-icons;
>    };
>  
> -  koreader = callPackage ../applications/misc/koreader {};
> +  koreader = callPackage ../applications/misc/koreader/src.nix {};

> Let's use `default.nix`.

Thanks; I didn't want to presume permission to do that.

@contrun and @neonfuz are you okay with me renaming `src.nix` to `default.nix`?
