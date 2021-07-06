From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Tue, 06 Jul 2021 12:09:50 +0000
Message-ID: <121711.rc664496275@nixpkgs.nixlore.dev>
In-Reply-To: <121711.rc664481401@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev> <121711.rc664481401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#discussion_r664496275
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/textext.nix b/pkgs/applications/graphics/inkscape/extensions/textext.nix
> @@ -0,0 +1,72 @@
> [...]
> +    rev = "1.3.1";
> +    sha256 = "0sq2gwlklgz55lqxrjnivjl8lmakr2c7dm3q10xlr0slhilrs7sv";
> +  };
> +
> +  patches = [
> +    # Make sure we can point directly to pdflatex in the extension,
> +    # instead of relying on the PATH (which might not have it)
> +    (runCommand "textext-paths.patch" {} ''

Ahh, TIL :)
