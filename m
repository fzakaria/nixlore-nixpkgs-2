From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bqn386: init at unstable-2022-05-16
Date: Mon, 20 Mar 2023 11:33:31 +0000
Message-ID: <222075.rc1141983353@nixpkgs.nixlore.dev>
In-Reply-To: <222075.rc1141546969@nixpkgs.nixlore.dev>
References: <222075@nixpkgs.nixlore.dev> <222075.rc1141546969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222075#discussion_r1141983353
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/bqn386/default.nix b/pkgs/data/fonts/bqn386/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "BQN386";
> +  version = "unstable-2022-05-16";
> +
> +  src = fetchFromGitHub {
> +    owner = "dzaima";
> +    repo = pname;

Why not reuse the `pname`?
