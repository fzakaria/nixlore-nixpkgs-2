From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Mon, 26 Dec 2022 20:43:23 +0000
Message-ID: <207453.rc1057341209@nixpkgs.nixlore.dev>
In-Reply-To: <207453.patch.c3161d81bd54@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.patch.c3161d81bd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1057341209
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgml/linuxdoc-tools/default.nix b/pkgs/tools/text/sgml/linuxdoc-tools/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      a variety of output formats, including HTML, TeX, DVI, PostScript, plain
> +      text, and groff source in manual-page format. The linuxdoc suite is
> +      provided for backward compatibility, because there are still many useful
> +      documents written in LinuxDoc DTD sgml source.
> +    '';
> +
> +    homepage = "https://gitlab.com/agmartin/linuxdoc-tools";
> +    license = with licenses; [ gpl3Plus free ];

How did you derive these licenses?
Based on https://gitlab.com/agmartin/linuxdoc-tools/-/blob/master/COPYING ; I see MIT and various stuff that I am not trivially able to map on free.
