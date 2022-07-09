From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookletimposer: add new package
Date: Sat, 09 Jul 2022 14:53:23 +0000
Message-ID: <176272.rc917276340@nixpkgs.nixlore.dev>
In-Reply-To: <176272.patch.4950cb01e533@nixpkgs.nixlore.dev>
References: <176272@nixpkgs.nixlore.dev> <176272.patch.4950cb01e533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176272#discussion_r917276340
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/bookletimposer/default.nix b/pkgs/applications/office/bookletimposer/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +     (python3.withPackages (ps: with ps; [ distutils_extra pypdf2 pygobject3 ]))
> +  ];
> +
> +  meta = {
> +    homepage = "https://kjo.herbesfolles.org/bookletimposer/";
> +    description = "A utility to achieve some basic imposition on PDF documents, especially designed to work on booklets";
> +    platforms = lib.platforms.linux;
> +    license = "GPL-3.0-or-later";

```suggestion
    license = lib.licenses.gpl3Plus;
```
