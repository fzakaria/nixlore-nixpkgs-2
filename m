From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.happy-eyeballs: 0.1.3 -> 0.3.0
Date: Wed, 21 Sep 2022 16:44:07 +0000
Message-ID: <180724.rc976767391@nixpkgs.nixlore.dev>
In-Reply-To: <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
References: <180724@nixpkgs.nixlore.dev> <180724.patch.ba35c251d390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180724#discussion_r976767391
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix b/pkgs/development/ocaml-modules/happy-eyeballs/lwt.nix
> @@ -4,23 +4,29 @@
> [...]
>      dns-client
>      happy-eyeballs
> +    cmdliner
>      logs
>      lwt
> +    mtime
>    ];
> +  doCheck = false;

```suggestion
```
`doCheck = false;` is default and is unnecessary as it is.
Is there interest in making `doCheck = true;` as default in the future?
@vbgl
