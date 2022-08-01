From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Mon, 01 Aug 2022 21:06:35 +0000
Message-ID: <184409.rc934920115@nixpkgs.nixlore.dev>
In-Reply-To: <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r934920115
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix b/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    sha256 = "sha256-UEzidH4ZWggcOWHHuAclHbbgATDBdogL99Ze0PlwRoc=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config vala intltool autoreconfHook wrapGAppsHook ];
> +  buildInputs = [ lightdm gtk3 pixman libcanberra libX11 libXext ];
> +
> +  postPatch = ''
> +    mkdir m4

Could you add a comment explaining why this is done?
