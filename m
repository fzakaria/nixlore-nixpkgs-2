From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Fri, 24 Nov 2023 16:09:43 +0000
Message-ID: <241717.rc1404500449@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1404394740@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1404394740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1404500449
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,344 @@
> [...]
> +    qtsystems
> +  ];
> +
> +  propagatedBuildInputs = [
> +    qtfeedback
> +    qtgraphicaleffects
> +    qtsvg
> +    qtwayland

wrapQtAppsHook will propagate qtwayland in linux
https://github.com/NixOS/nixpkgs/blob/b2063364e120e14ea5a120bd144ab75a1a3b83f5/pkgs/development/libraries/qt-5/5.15/default.nix#L355-L357
