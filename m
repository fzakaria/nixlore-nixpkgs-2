From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Fri, 04 Jun 2021 22:05:27 +0000
Message-ID: <106822.rc645880455@nixpkgs.nixlore.dev>
In-Reply-To: <106822.rc638402586@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.rc638402586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r645880455
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-music-kontrollers/generic.nix b/pkgs/applications/audio/open-music-kontrollers/generic.nix
> @@ -0,0 +1,39 @@
> [...]
> +  inherit version;
> +
> +  inherit postPatch;
> +
> +  inherit description;
> +
> +  src = fetchurl {
> +    url = url;

They are automatically generated.
Does that make my code OK, or did I misunderstand?
