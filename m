From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: use official build settings
Date: Sat, 24 Oct 2020 10:20:07 +0000
Message-ID: <101467.rc511380780@nixpkgs.nixlore.dev>
In-Reply-To: <101467.patch.7e353a307e44@nixpkgs.nixlore.dev>
References: <101467@nixpkgs.nixlore.dev> <101467.patch.7e353a307e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101467#discussion_r511380780
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -295,8 +281,7 @@ let
>  
>        # This is to ensure expansion of $out.
>        libExecPath="${libExecPath}"
> -      python build/linux/unbundle/replace_gn_files.py \
> -        --system-libraries ${toString gnSystemLibraries}
> +      python build/linux/unbundle/replace_gn_files.py --system-libraries ${toString gnSystemLibraries}

Not sure about these style changes, but doesn't matter anyway as it's fine either way (IMO).
