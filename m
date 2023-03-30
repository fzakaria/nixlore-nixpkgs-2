From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: add completion
Date: Thu, 30 Mar 2023 18:29:46 +0000
Message-ID: <223926.rc1153638070@nixpkgs.nixlore.dev>
In-Reply-To: <223926.patch.701f8d5f6d67@nixpkgs.nixlore.dev>
References: <223926@nixpkgs.nixlore.dev> <223926.patch.701f8d5f6d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223926#discussion_r1153638070
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -9,6 +9,8 @@
>  , writeText
>  , terraform-providers
>  , fetchpatch
> +, installShellFiles
> +, writeShellScript

```suggestion
```
Seems unused.
