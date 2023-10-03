From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ianny: init at 1.0.0beta.1
Date: Tue, 03 Oct 2023 18:21:21 +0000
Message-ID: <256173.rc1344539041@nixpkgs.nixlore.dev>
In-Reply-To: <256173@nixpkgs.nixlore.dev>
References: <256173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256173#discussion_r1344539041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ianny/default.nix b/pkgs/applications/misc/ianny/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "c0e519b3258e837184e639eb9174394be700da7f";
> +    hash = "sha256-+z8WXk8x/LHADzhOH6JlSuKDRhNvwrUTyTGcIfHB82k=";
> +  };
> +
> +  cargoHash = "sha256-ieUCWgRumwAW6va8J7OxlQYvQsqGqxYoS9XHpXx++2A=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ dbus.dev ];

Isn't this picked up by default?
