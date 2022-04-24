From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epub-thumbnailer: init unstable-2022-02-10
Date: Sun, 24 Apr 2022 01:16:20 +0000
Message-ID: <169883.rc857051072@nixpkgs.nixlore.dev>
In-Reply-To: <169883.rc856877165@nixpkgs.nixlore.dev>
References: <169883@nixpkgs.nixlore.dev> <169883.rc856877165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169883#discussion_r857051072
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/epub-thumbnailer/default.nix b/pkgs/tools/graphics/epub-thumbnailer/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, python3Packages, fetchFromGitHub}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "epub-thumbnailer";
> +  version = "unstable-2022-04-22";

hm you're right, I didn't know.
