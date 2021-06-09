From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: init at 0.3.0
Date: Wed, 09 Jun 2021 23:30:47 +0000
Message-ID: <126208.rc648749219@nixpkgs.nixlore.dev>
In-Reply-To: <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
References: <126208@nixpkgs.nixlore.dev> <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126208#discussion_r648749219
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoSha256 = "sha256-Gm5ZEFATsHyzL/yVrXZb/neGcTdrSq55rfma4pxM2XA=";
> +
> +  meta = {
> +    description = "A post-modern modal text editor.";
> +    homepage = "https://helix-editor.com";
> +    license = lib.licenses.mpl20;
> +    maintainers = [ lib.maintainers.yusdacra ];
> +  };

```suggestion
  meta = with lib;{
    description = "A post-modern modal text editor.";
    homepage = "https://helix-editor.com";
    license = licenses.mpl20;
    maintainers = with maintainers; [ yusdacra ];
  };
```
