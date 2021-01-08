From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rmview: init at 2.1
Date: Fri, 08 Jan 2021 18:53:24 +0000
Message-ID: <108798.rc554130295@nixpkgs.nixlore.dev>
In-Reply-To: <108798.rc554101723@nixpkgs.nixlore.dev>
References: <108798@nixpkgs.nixlore.dev> <108798.rc554101723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108798#discussion_r554130295
X-GitHub-Login: NickHu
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

Actually not sure, seems like the author just put the default GPL3 `LICENSE` file in the repo and nothing anywhere in the sources.
https://github.com/bordaigorl/rmview/blob/vnc/LICENSE
