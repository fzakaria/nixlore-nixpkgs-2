From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chayang: init at 0.1.0
Date: Fri, 04 Aug 2023 13:57:10 +0000
Message-ID: <226625.rc1284458620@nixpkgs.nixlore.dev>
In-Reply-To: <226625.patch.47851fa30f24@nixpkgs.nixlore.dev>
References: <226625@nixpkgs.nixlore.dev> <226625.patch.47851fa30f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226625#discussion_r1284458620
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/chayang/default.nix b/pkgs/tools/wayland/chayang/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "chayang";
> +  version = "0.1.0";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~emersion";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "3Vu9/Bu2WQe2Yx/2BK25pEpuPNwX6g3qoFUMznCFHeI=";

Can we use `hash` instead or is this fetcher limited to the old `sha256`?
