From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: init at 3.5.5
Date: Mon, 31 Jul 2023 08:33:06 +0000
Message-ID: <246317.rc1278960302@nixpkgs.nixlore.dev>
In-Reply-To: <246317.patch.b4395db6756b@nixpkgs.nixlore.dev>
References: <246317@nixpkgs.nixlore.dev> <246317.patch.b4395db6756b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246317#discussion_r1278960302
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/huanghongxun/HMCL/releases/download/release-${version}/HMCL-${version}.jar";
> +    hash = "sha256-bXZF38pd8I8cReuDNrZzDj1hp1Crk+P26JNiikUCg4g=";
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [

Sort things alphabetically in there.
