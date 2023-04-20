From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: init at 0.7.1
Date: Thu, 20 Apr 2023 23:45:11 +0000
Message-ID: <226992.rc1173180449@nixpkgs.nixlore.dev>
In-Reply-To: <226992@nixpkgs.nixlore.dev>
References: <226992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226992#discussion_r1173180449
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ukmm/default.nix b/pkgs/applications/emulators/ukmm/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  buildInputs = [
> +    atk
> +    glib
> +    gtk3-x11
> +  ];
> +
> +  meta = with lib; {
> +    description = "A new mod manager for The Legend of Zelda: Breath of the Wild. Successor to BCML.";

Oh also from [CONTRIBUTING.md#submitting-changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes), the description shouldn't end in a period.
