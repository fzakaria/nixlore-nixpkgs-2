From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 17:03:57 +0000
Message-ID: <239636.rc1248897443@nixpkgs.nixlore.dev>
In-Reply-To: <239636.patch.fc1b58b593bf@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.patch.fc1b58b593bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248897443
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -46,30 +46,47 @@ let
> [...]
> -    graphviz
> -    libxml2
> -    libxslt
> -    zip
> -    jing
> -    xmlformat
> -  ];
> +  nativeBuildInputs = with pkgs; [ nixos-render-docs ];

Keep the diff clean for now and future additions?

```suggestion
  nativeBuildInputs = with pkgs; [
    nixos-render-docs
  ];
```
