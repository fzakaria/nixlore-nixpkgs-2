From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fantasia-archive: init at 0.1.10
Date: Wed, 17 May 2023 22:57:49 +0000
Message-ID: <232290.rc1197139047@nixpkgs.nixlore.dev>
In-Reply-To: <232290.rc1195949297@nixpkgs.nixlore.dev>
References: <232290@nixpkgs.nixlore.dev> <232290.rc1195949297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232290#discussion_r1197139047
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fantasia-archive/default.nix b/pkgs/applications/office/fantasia-archive/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, makeDesktopItem
> +}:
> +
> +let
> +  pname = "fantasia-archive";
> +  version = "0.1.10";
> +
> +  archive = fetchzip {

If you're interested, you'll want the documentation for [`buildNpmPackage`](https://nixos.org/manual/nixpkgs/stable/#javascript-tool-specific). It looks like this application follows best practices for Electron apps, so it should mostly work out-of-the-box.
