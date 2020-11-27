From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Fri, 27 Nov 2020 11:34:58 +0000
Message-ID: <104658.rc531548488@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc528671486@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc528671486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r531548488
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libime/default.nix b/pkgs/development/libraries/libime/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv
> +, fetchFromGitHub
> +, cmake
> +, extra-cmake-modules
> +, boost
> +, python3
> +, fcitx5
> +}:

pretty sure missing dependencies will cause the build to fail in the configure phase.
