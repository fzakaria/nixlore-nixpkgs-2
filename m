From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flat-remix-gtk: init at 20201129
Date: Sat, 03 Oct 2020 13:25:23 +0000
Message-ID: <98637.rc499147789@nixpkgs.nixlore.dev>
In-Reply-To: <98637.patch.aff74ae7bb9f@nixpkgs.nixlore.dev>
References: <98637@nixpkgs.nixlore.dev> <98637.patch.aff74ae7bb9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98637#discussion_r499147789
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/flat-remix-gtk/default.nix b/pkgs/data/themes/flat-remix-gtk/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  dontBuild = true;
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;
> +    description = "GTK application theme inspired by material design";
> +    license = licenses.gpl3;

I think it is `gpl3Only`.
