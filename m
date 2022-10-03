From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Mon, 03 Oct 2022 19:20:44 +0000
Message-ID: <186112.rc986140611@nixpkgs.nixlore.dev>
In-Reply-To: <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r986140611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  };
> +  re2_branch = "2015-06-01";
> +  re2 = fetchurl {
> +    url = "https://github.com/manticoresoftware/re2/archive/${re2_branch}.zip";
> +    sha256 = "0wr9mpv409568zl97vgxvwimbinqw7j9x6i3jyn7zw6a0lvmfzcb";
> +  };
> +  stemmer = fetchurl {
> +    url = "https://snowballstem.org/dist/libstemmer_c.tgz";

This should be uploaded to web.archive.org since it lacks versioning.
