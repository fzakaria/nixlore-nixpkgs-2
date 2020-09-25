From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Fri, 25 Sep 2020 16:19:31 +0000
Message-ID: <98767.rc495095806@nixpkgs.nixlore.dev>
In-Reply-To: <98767.patch.fb2fc9552aac@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.patch.fb2fc9552aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r495095806
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "0nypvcqp4b0qfps35f7mz3d90zjh0v5wawpd06ra28q92nxblx17";
> +  };
> +
> +  # https://hotdoc.github.io/installing.html#build-options
> +  HOTDOC_BUILD_C_EXTENSION = "enabled";

Could you reorder the expression as in https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
