From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Sat, 24 Dec 2022 05:10:06 +0000
Message-ID: <207453.rc1056739940@nixpkgs.nixlore.dev>
In-Reply-To: <207453.patch.c3161d81bd54@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.patch.c3161d81bd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1056739940
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgml/linuxdoc-tools/default.nix b/pkgs/tools/text/sgml/linuxdoc-tools/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      a variety of output formats, including HTML, TeX, DVI, PostScript, plain
> +      text, and groff source in manual-page format. The linuxdoc suite is
> +      provided for backward compatibility, because there are still many useful
> +      documents written in LinuxDoc DTD sgml source.
> +    '';
> +
> +    homepage = "https://gitlab.com/agmartin/linuxdoc-tools";
> +    license = licenses.gpl3Plus; # and some more permisive licenses

Can you put a list of the licenses?
