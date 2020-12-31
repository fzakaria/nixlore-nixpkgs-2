From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-session-manager: init at 1.4.0
Date: Thu, 31 Dec 2020 04:58:09 +0000
Message-ID: <107997.rc550397066@nixpkgs.nixlore.dev>
In-Reply-To: <107997.patch.e061be375b02@nixpkgs.nixlore.dev>
References: <107997@nixpkgs.nixlore.dev> <107997.patch.e061be375b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107997#discussion_r550397066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/new-session-manager/default.nix b/pkgs/applications/audio/new-session-manager/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ meson pkg-config ninja ];
> +
> +  buildInputs = [ liblo libjack2 fltk ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +

```suggestion
  hardeningDisable = [ "format" ];

```
