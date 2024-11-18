From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Mon, 18 Nov 2024 11:43:13 +0000
Message-ID: <237540.rc1846445492@nixpkgs.nixlore.dev>
In-Reply-To: <237540.rc1845237047@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.rc1845237047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1846445492
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker/package.nix b/pkgs/by-name/pr/prism-model-checker/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  lib,
> +  stdenv,
> +  prism-model-checker-unwrapped,
> +  java,
> +  symlinkJoin,
> +  makeWrapper,
> +}:
> +symlinkJoin {

I don't see where the icons are referenced. They can be moved.
