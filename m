From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch-ui: Add wayland support
Date: Wed, 08 Nov 2023 23:12:28 +0000
Message-ID: <242271.rc1387298416@nixpkgs.nixlore.dev>
In-Reply-To: <242271.rc1308040401@nixpkgs.nixlore.dev>
References: <242271@nixpkgs.nixlore.dev> <242271.rc1308040401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242271#discussion_r1387298416
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/ui.nix b/pkgs/tools/networking/opensnitch/ui.nix
> @@ -33,6 +34,7 @@ python3Packages.buildPythonApplication rec {
>      pyinotify
>      notify2
>      pyasn
> +    qtwayland

You forgot to push
