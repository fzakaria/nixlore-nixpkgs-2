From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 28 Dec 2020 14:47:57 +0000
Message-ID: <104658.rc549373354@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc548553769@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc548553769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r549373354
X-GitHub-Login: poscat0x04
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

I don't think it will. It hasn't been changed for 10 years.
