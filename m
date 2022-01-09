From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagtime: init at 2018-09-02
Date: Sun, 09 Jan 2022 00:33:00 +0000
Message-ID: <154027.rc780720710@nixpkgs.nixlore.dev>
In-Reply-To: <154027.patch.f89427f939ae@nixpkgs.nixlore.dev>
References: <154027@nixpkgs.nixlore.dev> <154027.patch.f89427f939ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154027#discussion_r780720710
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tagtime/default.nix b/pkgs/applications/misc/tagtime/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      --replace '"__XT__"' \
> +                '"${xterm}/bin/xterm"'
> +  '';
> +
> +  meta = {
> +    description = "Stochastic Time Tracking for Space Cadets";
> +    longDescription = ''
> +      To determine how you spend your time, TagTime literally randomly samples you. At random times it pops up and asks what you're doing right at that moment. You answer with tags.

80-column
