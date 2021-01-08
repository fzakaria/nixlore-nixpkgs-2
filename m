From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Fri, 08 Jan 2021 17:20:36 +0000
Message-ID: <104658.rc554083134@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc553648904@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc553648904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r554083134
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xcb-imdkit/default.nix b/pkgs/development/libraries/xcb-imdkit/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    xorgproto
> +    uthash
> +  ];
> +
> +  propagatedBuildInputs = [

Some of these inputs are needed by other fcitx libraries. I find it tedious to add those dependencies so I guess this use of `propagatedBuildInputs` is fine?
