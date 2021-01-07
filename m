From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Thu, 07 Jan 2021 23:19:32 +0000
Message-ID: <104658.rc553649443@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.4ef648226128@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.4ef648226128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r553649443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-table-other.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-table-other.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    gettext
> +    libime
> +    boost
> +    fcitx5
> +  ];

Missing meta.
