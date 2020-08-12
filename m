From: "elliottvillars" <elliottvillars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbolator: init at 1.0.2
Date: Wed, 12 Aug 2020 16:35:55 +0000
Message-ID: <95022.rc469392141@nixpkgs.nixlore.dev>
In-Reply-To: <95022.rc469056085@nixpkgs.nixlore.dev>
References: <95022@nixpkgs.nixlore.dev> <95022.rc469056085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95022#discussion_r469392141
X-GitHub-Login: elliottvillars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/symbolator/default.nix b/pkgs/tools/misc/symbolator/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, python27Packages }:
> +
> +python27Packages.buildPythonApplication rec {

Symbolator lies in this awkward zone of trying to support both Python 2 and Python 3.
Would it be wise to fork symbolator, update it to use Python 3, and try to build it with Py3 packages?
