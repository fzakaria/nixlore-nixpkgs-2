From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 13 Jun 2023 15:56:57 +0000
Message-ID: <231951.rc1228368839@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1228368839
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,67 @@
> [...]
> +, sbsigntool
> +, rustPlatform
> +, fetchFromGitHub
> +, lib
> +}:
> +let
> +  uefiPkgs = import ../../../../. {
> +    inherit (stdenv.hostPlatform) systemd;

`systemd` -> `system`
