From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ocamlPackages.resto: init at 0.6.1
Date: Sun, 11 Jul 2021 08:45:37 +0000
Message-ID: <129522.rc667446163@nixpkgs.nixlore.dev>
In-Reply-To: <129522.patch.e141abc53070@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev> <129522.patch.e141abc53070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522#discussion_r667446163
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/resto/cohttp-client.nix b/pkgs/development/ocaml-modules/resto/cohttp-client.nix
> @@ -0,0 +1,30 @@
> [...]
> +    lwt
> +  ];
> +
> +  checkInputs = [
> +    resto-cohttp-server
> +    ezresto-directory
> +    # resto-cohttp-self-serving-client
> +  ];

```suggestion
```
