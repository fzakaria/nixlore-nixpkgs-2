From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.7.3 -> 3.8.0
Date: Fri, 15 Sep 2023 14:09:47 +0000
Message-ID: <255300.rc1327342409@nixpkgs.nixlore.dev>
In-Reply-To: <255300.patch.d7ef011d0c8a@nixpkgs.nixlore.dev>
References: <255300@nixpkgs.nixlore.dev> <255300.patch.d7ef011d0c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255300#discussion_r1327342409
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sops/default.nix b/pkgs/tools/security/sops/default.nix
> @@ -2,25 +2,25 @@
> [...]
>  
>    meta = with lib; {
> -    homepage = "https://github.com/mozilla/sops";
> -    description = "Mozilla sops (Secrets OPerationS) is an editor of encrypted files";
> -    changelog = "https://github.com/mozilla/sops/raw/v${version}/CHANGELOG.rst";
> +    homepage = "https://github.com/getsops/sops";
> +    description = "Simple and flexible tool for managing secrets";
> +    changelog = "https://github.com/getsops/sops/raw/v${version}/CHANGELOG.rst";

```suggestion
    changelog = "https://github.com/getsops/sops/blob/v${version}/CHANGELOG.rst";
```
