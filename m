From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulldown-cmark: init at 0.9.2
Date: Mon, 10 Apr 2023 22:42:22 +0000
Message-ID: <217765.rc1162144839@nixpkgs.nixlore.dev>
In-Reply-To: <217765.rc1162098615@nixpkgs.nixlore.dev>
References: <217765@nixpkgs.nixlore.dev> <217765.rc1162098615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217765#discussion_r1162144839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/pulldown-cmark/default.nix b/pkgs/tools/typesetting/pulldown-cmark/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-AAb+dSJ1oSRuvWu47VvzCeB6pQE6/+u69io2FsZoZHM=";
> +  };
> +
> +  cargoHash = "sha256-oOgwZMmrzYBFH1MaE7nMa1SPCACnfqYY3ttOECsnsVY=";
> +
> +  meta = {
> +    description = "A pull parser for CommonMark written in Rust";
> +    homepage = "https://github.com/${owner}/${pname}";

Clickable links are highly preferred
