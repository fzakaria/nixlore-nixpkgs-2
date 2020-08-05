From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtg: init at 0.4.0 (Getting Things GNOME)
Date: Wed, 05 Aug 2020 07:36:48 +0000
Message-ID: <94686.rc465532349@nixpkgs.nixlore.dev>
In-Reply-To: <94686.patch.bed192427b94@nixpkgs.nixlore.dev>
References: <94686@nixpkgs.nixlore.dev> <94686.patch.bed192427b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94686#discussion_r465532349
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liblarch/default.nix b/pkgs/development/python-modules/liblarch/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A python library built to easily handle data structure such are lists, trees and acyclic graphs";
> +    homepage = "https://github.com/getting-things-gnome/liblarch";
> +    downloadPage = "https://github.com/getting-things-gnome/liblarch/releases";
> +    license = licenses.lgpl3Only;

Looks like `lgpl3Plus` https://github.com/getting-things-gnome/liblarch/search?q=license&unscoped_q=license
