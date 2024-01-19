From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-sounds: init at 22.02
Date: Fri, 19 Jan 2024 19:24:34 +0000
Message-ID: <260947.rc1459605559@nixpkgs.nixlore.dev>
In-Reply-To: <260947.rc1459560771@nixpkgs.nixlore.dev>
References: <260947@nixpkgs.nixlore.dev> <260947.rc1459560771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260947#discussion_r1459605559
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix b/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      --replace 'project (lomiri-sounds)' 'project (lomiri-sounds LANGUAGES NONE)'
> +  '';
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];

Interesting… Didn't know that was a thing. I'll keep it in mind!
