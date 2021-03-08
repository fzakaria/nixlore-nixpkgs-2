From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-clipboard: init at 1.0
Date: Mon, 08 Mar 2021 20:34:32 +0000
Message-ID: <115450.rc589729278@nixpkgs.nixlore.dev>
In-Reply-To: <115450.patch.98484b06d994@nixpkgs.nixlore.dev>
References: <115450@nixpkgs.nixlore.dev> <115450.patch.98484b06d994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115450#discussion_r589729278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-clipboard/default.nix b/pkgs/shells/zsh/zsh-clipboard/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +      Ohmyzsh plugin that integrates kill-ring with system clipboard.
> +
> +      Key bindings for C-y, C-k, C-u, M-d, M-backspace and M-w are rebound.
> +      Behaviour of these keys should not be changed.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bb2020 ];
> +    platforms = with platforms; (linux ++ darwin);

```suggestion
    platforms = platforms.unix;
```
