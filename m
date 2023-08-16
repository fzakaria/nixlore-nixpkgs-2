From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cursor: init at 2.0.0
Date: Wed, 16 Aug 2023 17:00:38 +0000
Message-ID: <249423.rc1296195816@nixpkgs.nixlore.dev>
In-Reply-To: <249423.patch.c4ed81e15b8e@nixpkgs.nixlore.dev>
References: <249423@nixpkgs.nixlore.dev> <249423.patch.c4ed81e15b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249423#discussion_r1296195816
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/google-cursor/default.nix b/pkgs/data/icons/google-cursor/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/share/icons
> +    cp -r GoogleDot-* $out/share/icons
> +  '';
> +
> +  meta = with lib; {
> +    description = "An opensource cursor theme inspired by Google.";

https://nixos.org/manual/nixpkgs/stable/#var-meta-description
> Don’t include a period at the end.

```suggestion
    description = "An opensource cursor theme inspired by Google";
```
