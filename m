From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raider: init at 1.3.1
Date: Wed, 28 Dec 2022 19:51:00 +0000
Message-ID: <208136.rc1058557318@nixpkgs.nixlore.dev>
In-Reply-To: <208136.rc1058550265@nixpkgs.nixlore.dev>
References: <208136@nixpkgs.nixlore.dev> <208136.rc1058550265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208136#discussion_r1058557318
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/raider/default.nix b/pkgs/applications/misc/raider/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [
> +    gtk4
> +    libadwaita
> +  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +    mesonEmulatorHook

I can try. I don't rally know. Found it in a comment somewhere.
