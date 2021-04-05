From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-clipboard: init at 1.0
Date: Mon, 05 Apr 2021 19:28:38 +0000
Message-ID: <115450.rc607282769@nixpkgs.nixlore.dev>
In-Reply-To: <115450.patch.98484b06d994@nixpkgs.nixlore.dev>
References: <115450@nixpkgs.nixlore.dev> <115450.patch.98484b06d994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115450#discussion_r607282769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-clipboard/default.nix b/pkgs/shells/zsh/zsh-clipboard/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +      Ohmyzsh plugin that integrates kill-ring with system clipboard.
> +
> +      Key bindings for C-y, C-k, C-u, M-d, M-backspace and M-w are rebound.
> +      Behaviour of these keys should not be changed.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bb2020 ];
> +    platforms = with platforms; unix;

```suggestion
    platforms = platforms.unix;
```
