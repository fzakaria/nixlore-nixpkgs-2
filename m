From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Fri, 22 Sep 2023 17:54:14 +0000
Message-ID: <231384.rc1334676557@nixpkgs.nixlore.dev>
In-Reply-To: <231384.patch.c9e2bc6920c0@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev> <231384.patch.c9e2bc6920c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#discussion_r1334676557
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tailor-gui/default.nix b/pkgs/os-specific/linux/tailor-gui/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    cargoSetupHook
> +    pkg-config
> +    desktop-file-utils
> +    appstream-glib
> +    wrapGAppsHook4

this needs to be added to the lambda parameters
