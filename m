From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svkbd: init at 0.3
Date: Mon, 18 Jan 2021 19:27:51 +0000
Message-ID: <104147.rc559761570@nixpkgs.nixlore.dev>
In-Reply-To: <104147.patch.5e2d683c1828@nixpkgs.nixlore.dev>
References: <104147@nixpkgs.nixlore.dev> <104147.patch.5e2d683c1828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104147#discussion_r559761570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/svkbd/default.nix b/pkgs/tools/X11/svkbd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ libX11 libXft libXtst libXi libXinerama ];
> +
> +  makeFlags = [ "LAYOUT=${layout}" ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
