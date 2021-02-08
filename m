From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] LXDE small modifications
Date: Mon, 08 Feb 2021 14:43:47 +0000
Message-ID: <112366.rc572100741@nixpkgs.nixlore.dev>
In-Reply-To: <112366.rc572008626@nixpkgs.nixlore.dev>
References: <112366@nixpkgs.nixlore.dev> <112366.rc572008626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112366#discussion_r572100741
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfm/default.nix b/pkgs/development/libraries/libfm/default.nix
> @@ -8,8 +8,9 @@
>  , pkg-config
>  , vala
>  , extraOnly ? false
> -, withGtk3 ? true , gtk3, gtk2
> +, withGtk3 ? false, gtk2, gtk3

(Maybe LXDE needs some "global" variable to handle this.)
