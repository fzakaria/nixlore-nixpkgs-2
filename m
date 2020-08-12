From: "elliottvillars" <elliottvillars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbolator: init at 1.0.2
Date: Wed, 12 Aug 2020 16:32:42 +0000
Message-ID: <95022.rc469390274@nixpkgs.nixlore.dev>
In-Reply-To: <95022.rc469056085@nixpkgs.nixlore.dev>
References: <95022@nixpkgs.nixlore.dev> <95022.rc469056085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95022#discussion_r469390274
X-GitHub-Login: elliottvillars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/symbolator/default.nix b/pkgs/tools/misc/symbolator/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, python27Packages }:
> +
> +python27Packages.buildPythonApplication rec {

Yes, but symbolator requires pango which is available in either PyGTK, which appears to only have Python 2 bindings, or PyGObject which has Python 3 bindings but created runtime exceptions.
