From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 11.0.0 -> 11.0.1
Date: Tue, 04 Apr 2023 17:55:51 +0000
Message-ID: <224684.rc1157588467@nixpkgs.nixlore.dev>
In-Reply-To: <224684.patch.bcf48fab52fa@nixpkgs.nixlore.dev>
References: <224684@nixpkgs.nixlore.dev> <224684.patch.bcf48fab52fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224684#discussion_r1157588467
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -24,20 +28,21 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.mesonBool "remoting" buildRemoting)
>      "-Dpipewire=${lib.boolToString (pipewire != null)}"
>      "-Dimage-webp=${lib.boolToString (libwebp != null)}"
>      (lib.mesonBool "demo-clients" buildDemo)
>      "-Dsimple-clients="
>      "-Dtest-junit-xml=false"
> -    # TODO:
> -    #"--enable-clients"

This option can't be found now
