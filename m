From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ol: init at 2.4
Date: Fri, 02 Jun 2023 17:41:41 +0000
Message-ID: <220919.rc1214647388@nixpkgs.nixlore.dev>
In-Reply-To: <220919.patch.abf4bb2b47dd@nixpkgs.nixlore.dev>
References: <220919@nixpkgs.nixlore.dev> <220919.patch.abf4bb2b47dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220919#discussion_r1214647388
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ol/default.nix b/pkgs/development/compilers/ol/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "ol";
> +  version = "2.4";
> +
> +  src = fetchFromGitHub {
> +    owner  = "yuriy-chumak";
> +    repo   = "ol";
> +    rev    = version;
> +    sha256 = "0fyxvip4nmih866s7x4v52226crjda7pw3mmva34nckg33a8gapv";

Use `hash` instead of `sha256`.
