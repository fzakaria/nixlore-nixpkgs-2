From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salmon: init at 1.10.2
Date: Tue, 14 Nov 2023 22:31:31 +0000
Message-ID: <253179.rc1393390610@nixpkgs.nixlore.dev>
In-Reply-To: <253179.patch.ccef24c817ee@nixpkgs.nixlore.dev>
References: <253179@nixpkgs.nixlore.dev> <253179.patch.ccef24c817ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253179#discussion_r1393390610
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      procedure) to provide accurate expression estimates very quickly
> +      and while using little memory. Salmon performs its inference using
> +      an expressive and realistic model of RNA-seq data that takes into
> +      account experimental attributes and biases commonly observed in
> +      real RNA-seq data.
> +    '';
> +    homepage = "https://combine-lab.github.io/salmon";
> +    downloadPage = "https://github.com/COMBINE-lab/salmon/releases";

```suggestion
    downloadPage = "https://github.com/COMBINE-lab/salmon/releases";
    changelog = "https://github.com/COMBINE-lab/salmon/releases/tag/v${finalAttrs.version}";
```
