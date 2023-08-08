From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u2ps: init at 1.2
Date: Tue, 08 Aug 2023 21:06:51 +0000
Message-ID: <248008.rc1287690455@nixpkgs.nixlore.dev>
In-Reply-To: <248008.patch.95a20b3f39be@nixpkgs.nixlore.dev>
References: <248008@nixpkgs.nixlore.dev> <248008.patch.95a20b3f39be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248008#discussion_r1287690455
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/u2ps/default.nix b/pkgs/tools/text/u2ps/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  buildInputs = [ ghostscript_headless ];
> +
> +  meta = with lib; {
> +    description = "Unicode text to postscript converter.";
> +    longDescription = ''
> +      U2ps is text to postscript converter similar to a2ps,

U2ps is **a** text to postscript converter similar to a2ps ...

EDIT: also drop the period in `description` ([reference](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?plain=1#L45))
