From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Wed, 28 Jul 2021 11:07:51 +0000
Message-ID: <131271.rc678200953@nixpkgs.nixlore.dev>
In-Reply-To: <131271.rc678053350@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.rc678053350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r678200953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/astroid/default.nix b/pkgs/applications/networking/mailreaders/astroid/default.nix
> @@ -3,7 +3,7 @@
>  , gtkmm3, libpeas, gsettings-desktop-schemas, gobject-introspection, python3
>  
>  # vim to be used, should support the GUI mode.
> -, vim ? vim_configurable.override { features = "normal"; gui = "auto"; }
> +, vim

I fixed it in https://github.com/NixOS/nixpkgs/pull/131787.
