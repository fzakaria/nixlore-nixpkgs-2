From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: init at 0.14.0
Date: Mon, 09 Aug 2021 09:36:07 +0000
Message-ID: <133224.rc685046914@nixpkgs.nixlore.dev>
In-Reply-To: <133224.patch.9cf7759f9100@nixpkgs.nixlore.dev>
References: <133224@nixpkgs.nixlore.dev> <133224.patch.9cf7759f9100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133224#discussion_r685046914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sherlock/default.nix b/pkgs/tools/security/sherlock/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      lxml
> +      pysocks
> +      requests
> +      requests-futures
> +      soupsieve
> +      stem
> +      torrequest
> +    ]);

```suggestion
let
  pyenv = python3.withPackages (pp: with pp; [
    beautifulsoup4
    certifi
    colorama
    lxml
    pysocks
    requests
    requests-futures
    soupsieve
    stem
    torrequest
  ]);
```
