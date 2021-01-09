From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Sat, 09 Jan 2021 10:05:44 +0000
Message-ID: <104658.rc554344359@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc553648810@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc553648810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r554344359
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    pkgconfig
> +  ];
> +
> +  propagatedBuildInputs = [

the reason has been described here: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r554083134
