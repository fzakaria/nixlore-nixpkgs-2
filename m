From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome: bump extensions, expose gnome43Extensions
Date: Mon, 17 Oct 2022 15:55:32 +0000
Message-ID: <196424.rc997242496@nixpkgs.nixlore.dev>
In-Reply-To: <196424.patch.a8506443eb9f@nixpkgs.nixlore.dev>
References: <196424@nixpkgs.nixlore.dev> <196424.patch.a8506443eb9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196424#discussion_r997242496
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
> @@ -40,6 +40,10 @@
>        "transparent-window@pbxqdown.github.com",
>        "transparentwindows.mdirshad07"
>      ],
> +    "azan-islamic-prayer-times": [

You need to handle that collision in `extension-renames.nix`
