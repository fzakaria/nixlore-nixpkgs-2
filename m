From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 6.0.13 -> 6.1.7
Date: Tue, 27 Apr 2021 10:30:55 +0000
Message-ID: <120801.rc621080593@nixpkgs.nixlore.dev>
In-Reply-To: <120801.patch.715f47fe0641@nixpkgs.nixlore.dev>
References: <120801@nixpkgs.nixlore.dev> <120801.patch.715f47fe0641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120801#discussion_r621080593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/eternal-terminal/default.nix b/pkgs/tools/networking/eternal-terminal/default.nix
> @@ -3,22 +3,31 @@
> [...]
> +  ];
> +
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ gflags libsodium protobuf ];
> +  buildInputs = [ gflags openssl zlib libsodium protobuf ];
>  
>    meta = with lib; {
>      description = "Remote shell that automatically reconnects without interrupting the session";

Please update the homepage to https://eternalterminal.dev/.
