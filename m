From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-action-api: init at 1.1.2
Date: Sun, 17 Dec 2023 19:09:21 +0000
Message-ID: <261014.rc1429245293@nixpkgs.nixlore.dev>
In-Reply-To: <261014.rc1429219125@nixpkgs.nixlore.dev>
References: <261014@nixpkgs.nixlore.dev> <261014.rc1429219125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261014#discussion_r1429245293
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-action-api/default.nix b/pkgs/desktops/lomiri/qml/lomiri-action-api/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  patches = [
> +    ./0001-Drop-deprecated-qt5_use_modules.patch

I would agree, but another reviewer demanded it on another of these package. Applied it just to avoid further complaints.
