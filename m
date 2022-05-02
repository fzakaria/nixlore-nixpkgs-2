From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kroki-server: init at 0.17.0
Date: Mon, 02 May 2022 07:00:13 +0000
Message-ID: <169643.rc862627228@nixpkgs.nixlore.dev>
In-Reply-To: <169643.patch.fb0d38e797bf@nixpkgs.nixlore.dev>
References: <169643@nixpkgs.nixlore.dev> <169643.patch.fb0d38e797bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169643#discussion_r862627228
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/kroki-server/default.nix b/pkgs/tools/graphics/kroki-server/default.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, makeWrapper
> +, writeShellScript

This doesn't seem to be used anywhere
