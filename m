From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: init at 0.1.4
Date: Fri, 29 Jan 2021 16:48:28 +0000
Message-ID: <111151.rc566954489@nixpkgs.nixlore.dev>
In-Reply-To: <111151.patch.6a19b8547a1f@nixpkgs.nixlore.dev>
References: <111151@nixpkgs.nixlore.dev> <111151.patch.6a19b8547a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111151#discussion_r566954489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, lib, fetchurl, unzip }:
> +let

Can you resolve this let in? It makes the package way more complicated than it needs to be.
