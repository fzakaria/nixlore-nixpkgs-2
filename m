From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cardinal: init at 22.02
Date: Fri, 04 Mar 2022 15:38:41 +0000
Message-ID: <160488.rc819676802@nixpkgs.nixlore.dev>
In-Reply-To: <160488.patch.a59afced91da@nixpkgs.nixlore.dev>
References: <160488@nixpkgs.nixlore.dev> <160488.patch.a59afced91da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160488#discussion_r819676802
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cardinal/default.nix b/pkgs/applications/audio/cardinal/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, speexdsp
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "cardinal-${version}";
> +  version = "22.02";
> +
> +  src = fetchurl {

Why not use `fetchFromGitHub`?
