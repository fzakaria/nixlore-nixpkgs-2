From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coffeegrindsize: init at unstable-2021-04-20
Date: Wed, 01 Nov 2023 08:25:06 +0000
Message-ID: <257017.rc1378513547@nixpkgs.nixlore.dev>
In-Reply-To: <257017@nixpkgs.nixlore.dev>
References: <257017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257017#discussion_r1378513547
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coffeegrindsize/default.nix b/pkgs/applications/misc/coffeegrindsize/default.nix
> @@ -0,0 +1,50 @@
> +{ lib, python3, fetchFromGitHub }:
> +let
> +  python = python3.override {
> +    # for tkinter support
> +    x11Support = true;
> +  };
> +in

This is not really needed. You already include tkinter in the package definition below.
