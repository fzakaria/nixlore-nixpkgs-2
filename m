From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwd: init at 0.3
Date: Sun, 19 Mar 2023 14:37:52 +0000
Message-ID: <221929.rc1141377095@nixpkgs.nixlore.dev>
In-Reply-To: <221929.patch.477b3ed44bcc@nixpkgs.nixlore.dev>
References: <221929@nixpkgs.nixlore.dev> <221929.patch.477b3ed44bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221929#discussion_r1141377095
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwd/nottui-pretty.nix b/pkgs/development/ocaml-modules/lwd/nottui-pretty.nix
> @@ -0,0 +1,29 @@
> [...]
> +    version
> +    src
> +    ;
> +
> +  minimalOCamlVersion = "4.08";
> +  duneVersion = "3";
> +
> +  buildInputs = [ lwd nottui notty seq ];

```suggestion
  propagatedBuildInputs = [ nottui ];
```
