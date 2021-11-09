From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bismuth: init at 2.1.0
Date: Tue, 09 Nov 2021 14:15:30 +0000
Message-ID: <145196.rc745656435@nixpkgs.nixlore.dev>
In-Reply-To: <145196@nixpkgs.nixlore.dev>
References: <145196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145196#discussion_r745656435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1205,7 +1205,7 @@ mapAliases ({
>      plasma-applet-virtual-desktop-bar
>      kwin-dynamic-workspaces
>      kwin-tiling
> -    krohnkite
> +    krohnkite bismuth

Please only add aliases if we removed a top level entry, not for new packages.
