From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: init at 0.3.0
Date: Mon, 28 Jun 2021 12:46:49 +0000
Message-ID: <126208.rc659754086@nixpkgs.nixlore.dev>
In-Reply-To: <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
References: <126208@nixpkgs.nixlore.dev> <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126208#discussion_r659754086
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  cargoBuildFlags = [ "--features embed_runtime" ];
> +
> +  meta = with lib; {
> +    description = "A post-modern modal text editor.";
> +    homepage = "https://helix-editor.com";
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ yusdacra ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
