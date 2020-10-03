From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flat-remix-gtk: init at 20201129
Date: Sat, 03 Oct 2020 13:21:29 +0000
Message-ID: <98637.rc499147505@nixpkgs.nixlore.dev>
In-Reply-To: <98637.patch.aff74ae7bb9f@nixpkgs.nixlore.dev>
References: <98637@nixpkgs.nixlore.dev> <98637.patch.aff74ae7bb9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98637#discussion_r499147505
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/flat-remix-gtk/default.nix b/pkgs/data/themes/flat-remix-gtk/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  dontBuild = true;
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;

It is more helpful to explicitly write the homepage here. It would allow copying and pasting in a browser easily, for instance.

_Edited_: There is also a more specific page for it (https://drasite.com/flat-remix-gtk) that would be appropriate as a homepage. I suggest to use it.
