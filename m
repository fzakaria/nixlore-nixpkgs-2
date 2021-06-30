From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: init at 0.3.0
Date: Wed, 30 Jun 2021 00:26:20 +0000
Message-ID: <126208.rc661047670@nixpkgs.nixlore.dev>
In-Reply-To: <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
References: <126208@nixpkgs.nixlore.dev> <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126208#discussion_r661047670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoBuildFlags = [ "--features embed_runtime" ];
> +
> +  meta = with lib; {
> +    description = "A post-modern modal text editor";
> +    homepage = "https://helix-editor.com";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ yusdacra ];
> +    platforms = platforms.unix;

```suggestion
```

set by buildRustPackage
