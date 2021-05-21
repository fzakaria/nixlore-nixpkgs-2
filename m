From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] tcl: add Tcl packaging support
Date: Fri, 21 May 2021 19:34:21 +0000
Message-ID: <122472.rc637179497@nixpkgs.nixlore.dev>
In-Reply-To: <122472.patch.b7b9680e665f@nixpkgs.nixlore.dev>
References: <122472@nixpkgs.nixlore.dev> <122472.patch.b7b9680e665f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122472#discussion_r637179497
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -1,55 +1,67 @@
> [...]
> +      '';
> +
> +      meta = with lib; {
> +        description = "The Tcl scripting language";
> +        homepage = "https://www.tcl.tk/";
> +        license = licenses.tcltk;
> +        platforms = platforms.all;
> +        maintainers = with maintainers; [ agbrooks ];

Just wanted to note that after reaching out to the previous Tcl maintainer, `vrthra`, by e-mail, he indicated that he no longer has the time to serve as Tcl maintainer and suggested that I take over the responsibility. As such, I've removed him as maintainer and added myself.
