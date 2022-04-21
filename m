From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] colmap: fix for cuda11.6/gcc11
Date: Thu, 21 Apr 2022 20:06:50 +0000
Message-ID: <169623.rc855553967@nixpkgs.nixlore.dev>
In-Reply-To: <169623.patch.218f4ff3e0ba@nixpkgs.nixlore.dev>
References: <169623@nixpkgs.nixlore.dev> <169623.patch.218f4ff3e0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169623#discussion_r855553967
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -1,33 +1,49 @@
> [...]
> -     owner = "colmap";
> -     repo = "colmap";
> -     rev = version;
> -     sha256 = "sha256-uVAw6qwhpgIpHkXgxttKupU9zU+vD0Za0maw2Iv4x+I=";
> +    owner = "colmap";
> +    repo = "colmap";
> +    rev = version;
> +    sha256 = "sha256-uVAw6qwhpgIpHkXgxttKupU9zU+vD0Za0maw2Iv4x+I=";

nit: use hash instead of sha256
