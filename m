From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidal-dl: init at 2022.10.31.1
Date: Sun, 30 Apr 2023 13:29:45 +0000
Message-ID: <229121.rc1181232161@nixpkgs.nixlore.dev>
In-Reply-To: <229121.patch.e465743cc091@nixpkgs.nixlore.dev>
References: <229121@nixpkgs.nixlore.dev> <229121.patch.e465743cc091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229121#discussion_r1181232161
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tidal-dl/default.nix b/pkgs/tools/audio/tidal-dl/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, requests
> +, colorama
> +, prettytable
> +, pycrypto
> +, pydub
> +}:
> +let
> +  aigpy = buildPythonPackage rec {

I thought about packaging this dependency separately, but it's just a personal library (from the same author), and the only relevant software using it seems to be this one. Should I add `meta` to it?
