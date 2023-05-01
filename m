From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-dev: init at 7.0.0
Date: Mon, 01 May 2023 21:53:31 +0000
Message-ID: <227053.rc1181921614@nixpkgs.nixlore.dev>
In-Reply-To: <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev> <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053#discussion_r1181921614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zotero-dev/default.nix b/pkgs/applications/office/zotero-dev/default.nix
> @@ -0,0 +1,400 @@
> [...]
> +      rev = "00e854c6588f329b714250e450f4f7f663aa0222";
> +      hash = "sha256-Gvt37jObgSQ10GBYjnCLu5XbUAy3oVTkWPvHbhLF+fw=";
> +      fetchSubmodules = true;
> +    };
> +
> +    postPatch = ''
> +      sed -i -E "/-aL/a '--chmod=Du=rwx'," xpi/build_xpi
> +      #sed -i 's/-aL/-L/' xpi/build_xpi

```suggestion
```
