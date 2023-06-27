From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Tue, 27 Jun 2023 00:20:59 +0000
Message-ID: <232557.rc1242980059@nixpkgs.nixlore.dev>
In-Reply-To: <232557.rc1199572679@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.rc1199572679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1242980059
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  version = "2.0.0.dev119";
> +
> +  src = fetchFromGitHub {
> +    owner = "hikari-py";
> +    repo = "hikari";
> +    rev = version;
> +    hash = "sha256-4uMY0NZaLxl52Wl471xQ6JqWWVW5QzMOyrXeVaZltfo=";
> +    leaveDotGit = true;

I've removed `leaveDotGit` in favor of manually specifying the Git hash.
