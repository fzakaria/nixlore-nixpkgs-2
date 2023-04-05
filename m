From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linja-sike: init at 5.0
Date: Wed, 05 Apr 2023 09:17:48 +0000
Message-ID: <194819.rc1158253489@nixpkgs.nixlore.dev>
In-Reply-To: <194819.patch.fa25dcb6d815@nixpkgs.nixlore.dev>
References: <194819@nixpkgs.nixlore.dev> <194819.patch.fa25dcb6d815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194819#discussion_r1158253489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/linja-sike/default.nix b/pkgs/data/fonts/linja-sike/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  downloadToTemp = true;
> +  recursiveHash = true;
> +  postFetch = ''
> +    install -D $downloadedFile $out/share/fonts/opentype/linja-sike.otf
> +  '';
> +
> +  sha256 = "sha256-TJcKIK6byBb9/zyoKHTmhMpOGwHYG/ZPmm72huSO/Yo=";

```suggestion
  sha256 = "sha256-LkjG1Oao/LqKwI+eRZPzShTh7lz5DkooltXm7vxZC9w=";
```
