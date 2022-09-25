From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-icon-theme: 2022-02-28 -> 2022-09-20
Date: Sun, 25 Sep 2022 22:19:14 +0000
Message-ID: <192006.rc979468153@nixpkgs.nixlore.dev>
In-Reply-To: <192006.rc979461009@nixpkgs.nixlore.dev>
References: <192006@nixpkgs.nixlore.dev> <192006.rc979461009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192006#discussion_r979468153
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/fluent-icon-theme/default.nix b/pkgs/data/icons/fluent-icon-theme/default.nix
> @@ -1,73 +1,60 @@
> [...]
> +  fetchFromGitHub,
> +  gtk3,
> +  hicolor-icon-theme,
> +  jdupes,
> +  roundedIcons ? false,
> +  blackPanelIcons ? false,
> +  colorVariants ? [],
> +}: let

Was not aware of this fact. 
Will make sure to remember this when contributing in the future!
