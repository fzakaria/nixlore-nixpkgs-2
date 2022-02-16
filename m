From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update elpi 1.14
Date: Wed, 16 Feb 2022 16:39:27 +0000
Message-ID: <158612.rc808212790@nixpkgs.nixlore.dev>
In-Reply-To: <158612.patch.c105a127a6a7@nixpkgs.nixlore.dev>
References: <158612@nixpkgs.nixlore.dev> <158612.patch.c105a127a6a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158612#discussion_r808212790
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
> @@ -6,20 +6,21 @@ with builtins; with lib; let
> [...]
> -    { case = "8.15"; out = "1.12.1"; }
> +    { case = "8.15"; out = "1.13.0"; }
>      { case = "8.14"; out = "1.11.2"; }
>      { case = "8.13"; out = "1.11.1"; }
>      { case = "8.12"; out = "1.8.3_8.12"; }
>      { case = "8.11"; out = "1.6.3_8.11"; }
>    ] null;
> +  release."1.13.0".sha256     = "sha256-BZPVL8ymjrE9kVGyf6bpc+GA2spS5JBpkUtZi04nPis=";

```suggestion
  release."1.13.0".sha256     = "sha256-9vATtP8gds9m/KhyaODp2YfJZH1S52WfEIIvaWk7+sg=";
```
