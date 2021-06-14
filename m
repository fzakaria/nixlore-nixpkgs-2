From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Mon, 14 Jun 2021 20:06:52 +0000
Message-ID: <125427.rc651241442@nixpkgs.nixlore.dev>
In-Reply-To: <125427.patch.a3194b32c5a8@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev> <125427.patch.a3194b32c5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#discussion_r651241442
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/reason-native/default.nix b/pkgs/development/ocaml-modules/reason-native/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      prepkg = import somePath {
> +        inherit callPackage cli buildDunePackage atdgen junit qcheck-core re reason;
> +        inherit (reason-native) console file-context-printer fp pastel rely;
> +      };
> +    in
> +      buildDunePackage
> +        ({
> +          version = "2020-07-18-a33f152";

```suggestion
          version = "2021-02-17-aec0ac6";
```
