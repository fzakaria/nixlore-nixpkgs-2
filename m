From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Tue, 25 May 2021 05:41:13 +0000
Message-ID: <106822.rc638469086@nixpkgs.nixlore.dev>
In-Reply-To: <106822.rc638402498@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.rc638402498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r638469086
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-music-kontrollers/generic.nix b/pkgs/applications/audio/open-music-kontrollers/generic.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit pname;
> +
> +  inherit version;
> +
> +  inherit postPatch;
> +
> +  inherit description;

Please explain.
