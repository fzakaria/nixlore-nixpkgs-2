From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-actions-runner: unstable-2023-02-08 -> unstable-2023-03-18
Date: Mon, 20 Mar 2023 16:07:48 +0000
Message-ID: <222217.rc1142365734@nixpkgs.nixlore.dev>
In-Reply-To: <222217.patch.daf33aca55f0@nixpkgs.nixlore.dev>
References: <222217@nixpkgs.nixlore.dev> <222217.patch.daf33aca55f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222217#discussion_r1142365734
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix b/pkgs/development/tools/continuous-integration/gitea-actions-runner/default.nix
> @@ -2,17 +2,17 @@
> [...]
> -    rev = "990cf93c7136669408eb1832cd05df3ad4dd81b3";
> -    sha256 = "1ysp7g199dzh1zpxxhki88pn96qghln7a5g8zfjip9173q1rgiyb";
> +    rev = "v${version}";
> +    sha256 = "sha256-2a5a9AcRNsjWSlUtGw4fF/cixVNoEGOg+KXkQBELui8=";
>    };
>  
> -  vendorSha256 = "0a3q7rsk37dc6v3vnqaywkimaqvyjmkrwljhcjcnswsdfcgng62b";
> +  vendorSha256 = "sha256-+d5KG841nnKhR/Rl/pm+wX6WIchBsaLBQxRaGYR5D+8=";

```suggestion

  ldflags = [
    "-s"
    "-w"
    "-X gitea.com/gitea/act_runner/cmd.version=${version}"
  ];

```
