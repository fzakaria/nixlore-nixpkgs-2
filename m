From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-action-api: init at 1.1.2
Date: Sun, 17 Dec 2023 18:27:22 +0000
Message-ID: <261014.rc1429237138@nixpkgs.nixlore.dev>
In-Reply-To: <261014.rc1429219125@nixpkgs.nixlore.dev>
References: <261014@nixpkgs.nixlore.dev> <261014.rc1429219125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261014#discussion_r1429237138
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

Submitted upstream & `fetchpatch`ed, along with `finalAttrs.doCheck` -> `finalAttrs.finalPackage.doCheck` and a reference to the Qt5 `qdoc` PR.
