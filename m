From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-notifications: init at 1.3.0
Date: Sun, 17 Dec 2023 18:00:20 +0000
Message-ID: <261036.rc1429224863@nixpkgs.nixlore.dev>
In-Reply-To: <261036.patch.a9e9acff4f56@nixpkgs.nixlore.dev>
References: <261036@nixpkgs.nixlore.dev> <261036.patch.a9e9acff4f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261036#discussion_r1429224863
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix b/pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    owner = "ubports";
> +    repo = "development/core/lomiri-notifications";
> +    rev = finalAttrs.version;
> +    hash = "sha256-EGslfTgfADrmVGhNLG7HWqcDKhu52H/r41j7fxoliko=";
> +  };
> +
> +  patches = [
> +    ./0001-Drop-deprecated-qt5_use_modules.patch

Can this be upstreamed and fetched?
