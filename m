From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epub-thumbnailer: init unstable-2022-02-10
Date: Sun, 24 Apr 2022 01:15:57 +0000
Message-ID: <169883.rc857051048@nixpkgs.nixlore.dev>
In-Reply-To: <169883.rc856877106@nixpkgs.nixlore.dev>
References: <169883@nixpkgs.nixlore.dev> <169883.rc856877106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169883#discussion_r857051048
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/epub-thumbnailer/default.nix b/pkgs/tools/graphics/epub-thumbnailer/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "epub-thumbnailer";
> +  version = "unstable-2022-04-22";
> +
> +  src = fetchFromGitHub {
> +    owner = "marianosimone";
> +    repo = pname;
> +    rev = version;

oh yeah, what a silly mistake.
