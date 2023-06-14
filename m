From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxdvdrip: 1.76 -> 1.77
Date: Wed, 14 Jun 2023 12:24:40 +0000
Message-ID: <237707.rc1229524423@nixpkgs.nixlore.dev>
In-Reply-To: <237707.patch.6bdabf8a8ba4@nixpkgs.nixlore.dev>
References: <237707@nixpkgs.nixlore.dev> <237707.patch.6bdabf8a8ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237707#discussion_r1229524423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lxdvdrip/default.nix b/pkgs/applications/video/lxdvdrip/default.nix
> @@ -2,16 +2,16 @@
> [...]
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/lxdvdrip/lxdvdrip-${version}.tgz";
> -    sha256 = "0vgslc7dapfrbgslnaicc8bggdccyrvcgjv1dwi19qswhh7jkzj6";
> +    hash = "sha256-OzHrscftsCmJvSw7bb/Z2WDP322VCuQDY58dW2OqxB8=";
>    };
>  
>    prePatch = ''

```suggestion
  postPatch = ''
```
