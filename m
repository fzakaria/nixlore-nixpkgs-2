From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 03:40:21 +0000
Message-ID: <241717.rc1359749684@nixpkgs.nixlore.dev>
In-Reply-To: <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.patch.55af41414af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359749684
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +    ]}; do
> +      sed -i -e "/$badUnitTest/d" tests/unit/unit.pro
> +    done
> +
> +    # These tests don't fail explicitly, but issue warnings that the test suite doesn't expect, which it turns into errors
> +    for unexpectedWarningTest in ${lib.strings.concatStringsSep "" [
> +      # qml/Lomiri/Components/1.2/Toolbar.qml:96: TypeError: Cannot read property 'locked' of null
> +      # I don't know QML enough to fix this, upstream supposedly knows about this already

> upstream supposedly knows about this already

can you add a link?
