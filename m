From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ocamlPackages.resto: init at 0.6.1
Date: Mon, 12 Jul 2021 11:49:19 +0000
Message-ID: <129522.rc667861371@nixpkgs.nixlore.dev>
In-Reply-To: <129522.rc667810919@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev> <129522.rc667810919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522#discussion_r667861371
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/resto/ezresto.nix b/pkgs/development/ocaml-modules/resto/ezresto.nix
> @@ -0,0 +1,16 @@
> [...]
> +    uri
> +    resto
> +    resto-json
> +  ];
> +
> +  checkInputs = [
> +    lwt
> +  ];

Removed
