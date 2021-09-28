From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.1 -> 1.3
Date: Tue, 28 Sep 2021 16:12:06 +0000
Message-ID: <139688.rc717737866@nixpkgs.nixlore.dev>
In-Reply-To: <139688.patch.180f7099015a@nixpkgs.nixlore.dev>
References: <139688@nixpkgs.nixlore.dev> <139688.patch.180f7099015a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139688#discussion_r717737866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/stgit/default.nix b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
> @@ -4,23 +4,25 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-gfPf1yRmx1Mn1TyCBWmjQJBgXLlZrDcew32C9o6uNYk=";
> +    sha256 = "0wa3ba7afnbb1h08n9xr0cqsg93rx0qd9jv8a34mmpp0lpijmjw6";
>    };
>  
> -  nativeBuildInputs = [ installShellFiles asciidoc xmlto docbook_xsl ];
> +  nativeBuildInputs =
> +    [ installShellFiles asciidoc xmlto docbook_xsl docbook_xml_dtd_45 ];

```suggestion
  nativeBuildInputs = [ installShellFiles asciidoc xmlto docbook_xsl docbook_xml_dtd_45 ];
```
