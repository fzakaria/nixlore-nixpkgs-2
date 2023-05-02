From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: 2023-02-01 -> 0.2.0
Date: Tue, 02 May 2023 10:57:12 +0000
Message-ID: <229433.rc1182395874@nixpkgs.nixlore.dev>
In-Reply-To: <229433.rc1182365405@nixpkgs.nixlore.dev>
References: <229433@nixpkgs.nixlore.dev> <229433.rc1182365405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229433#discussion_r1182395874
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -103,7 +104,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/dzaima/CBQN/";
>      description = "BQN implementation in C";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ AndersonTorres sternenseemann synthetica shnarazk ];
> +    maintainers = with maintainers; [ AndersonTorres sternenseemann synthetica shnarazk detegr ];

Added myself as maintainer for bytecode package as well. EDIT: and other relevant modules, too.
