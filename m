From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Fri, 24 Nov 2023 14:06:59 +0000
Message-ID: <241717.rc1404390619@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359749582@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359749582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1404390619
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +      "tst_toggles.13.qml"
> +
> +      # SignalSpy on QML shader compilers are failing for unknown reasons
> +      "tst_icon.11.qml"
> +      "tst_icon.13.qml"
> +    ]}; do
> +      find tests/unit -name $badQmlTest -delete
> +    done

Is it possible to submit a patch to upstream so we can automatically disable (or add a qmake flag to disable) these broken tests in the sandbox?
