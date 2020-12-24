From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Thu, 24 Dec 2020 15:05:35 +0000
Message-ID: <104658.rc548553769@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.ea1e46a232cc@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.ea1e46a232cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r548553769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libime/default.nix b/pkgs/development/libraries/libime/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, boost
> +, python3
> +, fcitx5
> +}:
> +
> +let
> +  table = fetchurl {
> +    url = "https://download.fcitx-im.org/data/table.tar.gz";

Will this change over time and cause a hash mismtach?
