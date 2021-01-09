From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rmview: init at 2.1
Date: Sat, 09 Jan 2021 00:09:03 +0000
Message-ID: <108798.rc554255806@nixpkgs.nixlore.dev>
In-Reply-To: <108798.rc554101723@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev> <108798.rc554101723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798#discussion_r554255806
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  preFixup = ''
> +    wrapQtApp "$out/bin/rmview"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A fast live viewer for reMarkable 1 and 2";
> +    homepage = "https://github.com/bordaigorl/rmview";
> +    license = licenses.gpl3;

It does seem `licenses.gpl3Plus`, because otherwise the author needs to explicitly remove "any or later" references.
