From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 9.1.2 -> 10.2.0
Date: Mon, 19 Sep 2022 03:17:42 +0000
Message-ID: <190152.rc973836630@nixpkgs.nixlore.dev>
In-Reply-To: <190152.patch.7c8106b82b4b@nixpkgs.nixlore.dev>
References: <190152@nixpkgs.nixlore.dev> <190152.patch.7c8106b82b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190152#discussion_r973836630
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -44,42 +43,26 @@ let
> [...]
>    };
>  
>    webassets = fetchFromGitHub {
>      owner = "gravitational";
>      repo = "webassets";
> -    rev = "67e608db77300d8a6cb17709be67f12c1d3271c3";
> -    sha256 = "sha256-o4qjXGaNi5XDSUQrUuU+G77EdRnvJ1WUPWrryZU1CUE=";
> +    rev = "eb34904732b6b23f7382dfbb20fed050a9369b31";

v10.2.0 is supposed to include gravitational/webassets@789ca5098b3e1f66c0bea2d2014ae247b3c1f74f; see https://github.com/gravitational/teleport/tree/v10.2.0.

There’s now a v10.2.2 which uses gravitational/webassets@e42ac15dbc20b8e302187a4ad9cf2ce95df2e7ae.
