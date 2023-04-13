From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init labplot, cantor and supporting libraries
Date: Thu, 13 Apr 2023 22:26:03 +0000
Message-ID: <179752.rc1166085408@nixpkgs.nixlore.dev>
In-Reply-To: <179752.patch.abf66be4b208@nixpkgs.nixlore.dev>
References: <179752@nixpkgs.nixlore.dev> <179752.patch.abf66be4b208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179752#discussion_r1166085408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/cantor.nix b/pkgs/applications/kde/cantor.nix
> @@ -0,0 +1,100 @@
> [...]
> +    python3
> +    R
> +    sagelib
> +  ];
> +
> +  qtWrapperArgs = [
> +    "--prefix PATH : ${placeholder "out"}/bin"
> +    "--prefix PATH : ${sagelib}/bin"

```suggestion
    "--prefix PATH : ${placeholder "out"}/bin:${sagelib}/bin"
```
