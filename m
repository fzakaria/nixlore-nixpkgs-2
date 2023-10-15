From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 03:36:43 +0000
Message-ID: <241717.rc1359748595@nixpkgs.nixlore.dev>
In-Reply-To: <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359748595
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +      tests/unit/visual/tst_visual.cpp \
> +      tests/unit/visual/tst_icon.{11,13}.qml \
> +      tests/unit/visual/tst_imageprovider.11.qml \
> +      --replace '/usr/share' '${ubuntu-themes}/share'
> +
> +    # lomiri-mobile rename comes from where? maybe distro-specific change, maybe they use a different Suru?
> +    substituteInPlace tests/unit/visual/tst_imageprovider.11.qml \
> +      --replace 'lomiri-mobile' 'ubuntu-mobile'

I don't know why they did that but it seems to originate from https://gitlab.com/ubports/development/core/lomiri-ui-toolkit/-/commit/976aeb5f40291044dcebb6d221821ef27bd44a78
