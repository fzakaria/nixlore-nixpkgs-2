From: "meain" <meain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: init at 0.0.7
Date: Fri, 14 Apr 2023 04:06:05 +0000
Message-ID: <226044.rc1166256892@nixpkgs.nixlore.dev>
In-Reply-To: <226044.rc1166007109@nixpkgs.nixlore.dev>
References: <226044@nixpkgs.nixlore.dev> <226044.rc1166007109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226044#discussion_r1166256892
X-GitHub-Login: meain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/iamb/default.nix b/pkgs/applications/networking/instant-messengers/iamb/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "ulyssa";
> +    repo = "iamb";
> +    rev = "v${version}";
> +    hash = "sha256-KKr7dfFSffkFgqcREy/3RIIn5c5IxhFR7CjFJqCmqdM=";
> +  };
> +
> +  cargoHash = "sha256-/OBGRE9zualLnMh9Ikh9s9IE9b8mEmAC/H5KUids8a8=";
> +

From reading the docs, `AppKit` seems to be only necessary for graphical apps and this is a tui app. Let me know if there is something that I am missing.
I don't have a mac to test the build, but I can maybe limit the platforms this builds on to be safe.
