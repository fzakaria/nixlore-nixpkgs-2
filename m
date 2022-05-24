From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] i3-rounded: init at 4.20.1
Date: Tue, 24 May 2022 22:25:40 +0000
Message-ID: <174215.rc881011174@nixpkgs.nixlore.dev>
In-Reply-To: <174215.patch.ddf0c8df3196@nixpkgs.nixlore.dev>
References: <174215@nixpkgs.nixlore.dev> <174215.patch.ddf0c8df3196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174215#discussion_r881011174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/rounded.nix b/pkgs/applications/window-managers/i3/rounded.nix
> @@ -0,0 +1,27 @@
> +{ fetchFromGitHub, lib, i3 }:
> +
> +i3.overrideAttrs (oldAttrs: rec {
> +  pname = "i3-rounded";
> +  version = "524c9f7b50f8c540b2ae3480b242c30d8775f98e";

Please use the unstable-XXXX-XX-XX format and inline the rev.
