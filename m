From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Wed, 07 Jun 2023 13:50:04 +0000
Message-ID: <236382.rc1221637844@nixpkgs.nixlore.dev>
In-Reply-To: <236382.patch.5506618237a6@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.patch.5506618237a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1221637844
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -539,3 +553,15 @@ xindy = stdenv.mkDerivation {
>  };
>  
>  }
> +// lib.optionalAttrs (version >= "2023")

```suggestion
// lib.versionAtLeast "2023" version
```
