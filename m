From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayosd: init at unstable-2023-05-09
Date: Wed, 10 May 2023 06:16:44 +0000
Message-ID: <230872.rc1189404331@nixpkgs.nixlore.dev>
In-Reply-To: <230872.rc1189398695@nixpkgs.nixlore.dev>
References: <230872@nixpkgs.nixlore.dev> <230872.rc1189398695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230872#discussion_r1189404331
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/osd.nix b/pkgs/applications/window-managers/sway/osd.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ErikReider";
> +    repo = "SwayOSD";
> +    rev = "5c2176ae6a01a18fdc2b0f5d5f593737b5765914";
> +    hash = "sha256-rh42J6LWgNPOWYLaIwocU1JtQnA5P1jocN3ywVOfYoc=";
> +  };
> +
> +  cargoHash = "sha256-/va3ES6HqFLh3+YFjyj8/x65wvkW0cU9v3fl6pEQ084=";

You are right, I got the same hash this time. No idea what happened but I'll edit it for now.
