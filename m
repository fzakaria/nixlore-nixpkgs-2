From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonic-pi: add updateScript and add ruby to nativeBuildInputs
Date: Tue, 03 Jan 2023 06:09:33 +0000
Message-ID: <201755.rc1060298636@nixpkgs.nixlore.dev>
In-Reply-To: <201755.patch.5988ada8358c@nixpkgs.nixlore.dev>
References: <201755@nixpkgs.nixlore.dev> <201755.patch.5988ada8358c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201755#discussion_r1060298636
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
>      copyDesktopItems
>      cmake
>      pkg-config
> +    ruby

I think this should then also be removed from `checkInputs`.
