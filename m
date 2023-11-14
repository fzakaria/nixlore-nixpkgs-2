From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Tue, 14 Nov 2023 22:30:15 +0000
Message-ID: <253179.rc1393389457@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.ccef24c817ee@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.ccef24c817ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1393389457
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "Tool for quantifying the expression of transcripts " +
> +                  "using RNA-seq data";

Just one line please.

```suggestion
    description = "Tool for quantifying the expression of transcripts using RNA-seq data";
```
