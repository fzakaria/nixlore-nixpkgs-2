From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.14.0 -> 1.15.1
Date: Fri, 12 Jun 2020 11:28:23 +0000
Message-ID: <90179.rc439364190@nixpkgs.nixlore.dev>
In-Reply-To: <90179.patch.9fc60b36cbd5@nixpkgs.nixlore.dev>
References: <90179@nixpkgs.nixlore.dev> <90179.patch.9fc60b36cbd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90179#discussion_r439364190
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -58,6 +58,7 @@ buildPythonApplication rec {
>      unpaddedbase64
>      typing-extensions
>      authlib
> +    pyjwt

Good catch :+1:
