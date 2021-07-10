From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ocamlPackages.resto: init at 0.6.1
Date: Sat, 10 Jul 2021 19:44:52 +0000
Message-ID: <129522.rc667378075@nixpkgs.nixlore.dev>
In-Reply-To: <129522.patch.22e70af7e850@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev> <129522.patch.22e70af7e850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522#discussion_r667378075
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/resto/default.nix b/pkgs/development/ocaml-modules/resto/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  checkInputs = [
> +    json-data-encoding
> +    json-data-encoding-bson
> +    ezjsonm
> +    lwt
> +    # resto-directory
> +  ];
> +

```suggestion
```

This dead code is probably not needed.
