From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mainsail: init at 2.4.1
Date: Wed, 08 Mar 2023 16:28:38 +0000
Message-ID: <220148.rc1129720412@nixpkgs.nixlore.dev>
In-Reply-To: <220148.patch.d3b4a6ee385c@nixpkgs.nixlore.dev>
References: <220148@nixpkgs.nixlore.dev> <220148.patch.d3b4a6ee385c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220148#discussion_r1129720412
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mainsail/default.nix b/pkgs/applications/misc/mainsail/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "mainsail";
> +  version = "2.4.1";
> +
> +  src = fetchzip {
> +    url = "https://github.com/mainsail-crew/mainsail/releases/download/v${version}/mainsail.zip";

Why are we not building it from source via `buildNpmPackage`?
