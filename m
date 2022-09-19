From: "z0al" <z0al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Mon, 19 Sep 2022 23:31:33 +0000
Message-ID: <191981.rc974764754@nixpkgs.nixlore.dev>
In-Reply-To: <191981.patch.02aa8be7574e@nixpkgs.nixlore.dev>
References: <191981@nixpkgs.nixlore.dev> <191981.patch.02aa8be7574e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191981#discussion_r974764754
X-GitHub-Login: z0al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
> @@ -20,37 +20,209 @@
> [...]
> +      "synaptic-button@fthx",
> +      "synaptic-button@fthx"
> +    ],
>      "bottompanel": [
>        "bottompanel@tmoer93",
>        "bottom-panel@sulincix"
>      ],
> -    "noannoyance": [

This entry seems gone. What should happen to the records in `extensionRenames.nix`?
