From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula-java: Init at 1.04
Date: Mon, 08 Feb 2021 15:35:45 +0000
Message-ID: <110905.rc572142878@nixpkgs.nixlore.dev>
In-Reply-To: <110905.rc565131437@nixpkgs.nixlore.dev>
References: <110905@nixpkgs.nixlore.dev> <110905.rc565131437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110905#discussion_r572142878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tabula-java/default.nix b/pkgs/applications/misc/tabula-java/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    longDescription = ''
> +      tabula-java is the table extraction engine that powers
> +      Tabula. You can use tabula-java as a command-line tool to
> +      programmatically extract tables from PDFs.
> +    '';
> +    homepage = "https://tabula.technology/";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.jbaum98 ];

Sorry about that. I've posted the default message but that did not apply here. This change should go into the package init commit but you need to add yourself as a maintainer first which should go into its own commit.
