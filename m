From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Mon, 14 Nov 2022 15:01:57 +0000
Message-ID: <199363.rc1021651138@nixpkgs.nixlore.dev>
In-Reply-To: <199363.patch.e19a89921ef9@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.patch.e19a89921ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1021651138
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -18,17 +18,15 @@
>  */
>  { pkgs
>  , lib
> -, options
> -, transformOptions ? lib.id  # function for additional tranformations of the options
> +, options, transformOptions ? lib.id, moduleSources ? [] # passed to optionsToDocTemplate

```suggestion
, options
, transformOptions ? lib.id
, moduleSources ? [] # passed to optionsToDocTemplate
```
