From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookletimposer: add new package
Date: Sat, 04 Jun 2022 17:53:30 +0000
Message-ID: <176272.rc889599387@nixpkgs.nixlore.dev>
In-Reply-To: <176272.patch.4950cb01e533@nixpkgs.nixlore.dev>
References: <176272@nixpkgs.nixlore.dev> <176272.patch.4950cb01e533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176272#discussion_r889599387
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/bookletimposer/default.nix b/pkgs/applications/office/bookletimposer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +     gtk3
> +     (python3.withPackages
> +       (ps: with ps; [ distutils_extra pypdf2 pygobject3 ]))
> +  ];
> +
> +  meta = {
> +    homepage = "https://kjo.herbesfolles.org/bookletimposer/";
> +    description = "an utility to achieve some basic imposition on PDF documents, especially designed to work on booklets";

```suggestion
    description = "A utility to achieve some basic imposition on PDF documents, especially designed to work on booklets";
```
