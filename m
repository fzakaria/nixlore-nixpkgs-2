From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trimmomatic: init at 0.39
Date: Sat, 09 Sep 2023 19:03:30 +0000
Message-ID: <253909.rc1320631013@nixpkgs.nixlore.dev>
In-Reply-To: <253909.patch.f0a5d546dd03@nixpkgs.nixlore.dev>
References: <253909@nixpkgs.nixlore.dev> <253909.patch.f0a5d546dd03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253909#discussion_r1320631013
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/trimmomatic/default.nix b/pkgs/applications/science/biology/trimmomatic/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      Trimmomatic performs a variety of useful trimming tasks for illumina
> +      paired-end and single ended data: adapter trimming, quality trimming,
> +      cropping to a specified length, length filtering, quality score
> +      conversion.
> +    '';
> +    homepage = "http://www.usadellab.org/cms/?page=trimmomatic";
> +    downloadPage = "https://github.com/usadellab/Trimmomatic/releases";
> +    license = licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Only;
```
