From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Thu, 08 Jun 2023 15:37:52 +0000
Message-ID: <236675.rc1223225713@nixpkgs.nixlore.dev>
In-Reply-To: <236675.rc1223172004@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev> <236675.rc1223172004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#discussion_r1223225713
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -0,0 +1,66 @@
> +{ stdenv
> +, meson
> +, ninja
> +, cmake
> +, pkg-config
> +, lit
> +, nixUnstable

Just curious but which features on `nixUnstable` are required for nixd?
