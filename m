From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-secret-service: unstable-2020-04-12 -> unstable-2022-03-21
Date: Mon, 11 Jul 2022 13:55:36 +0000
Message-ID: <168879.rc917963052@nixpkgs.nixlore.dev>
In-Reply-To: <168879.patch.d9119dbbdfc3@nixpkgs.nixlore.dev>
References: <168879@nixpkgs.nixlore.dev> <168879.patch.d9119dbbdfc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168879#discussion_r917963052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pass-secret-service.nix b/nixos/tests/pass-secret-service.nix
> @@ -0,0 +1,74 @@
> [...]
> +          print("Done!  dbus-org.freedesktop.secrets should now be active.")
> +        '')
> +        pkgs.pass
> +      ];
> +
> +      programs.gnupg = {
> +        agent.enable = true;
> +        agent.pinentryFlavor = "gtk2";

Can we use a more up to date gtk3?
